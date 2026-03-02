import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static const _timeout = Duration(seconds: 30);
  static const _timeoutMsg =
      'Request timed out. Please make sure Email/Password sign-in is enabled '
      'in Firebase Console and the Identity Toolkit API is enabled in Google Cloud Console.';

  Future<UserModel?> login(String email, String password) async {
    try {
      UserCredential result = await _auth
          .signInWithEmailAndPassword(email: email, password: password)
          .timeout(_timeout, onTimeout: () => throw _timeoutMsg);
      User? user = result.user;
      if (user != null) {
        // Force-refresh the ID token so Firestore receives valid auth credentials.
        // On Flutter Web, without this the auth token may not be propagated yet,
        // causing Firestore reads to be rejected (resulting in a timeout).
        await user.getIdToken(true);
        // Small delay to let the auth state fully settle on web.
        await Future.delayed(const Duration(milliseconds: 500));
        return await getUserData(user.uid);
      }
    } on FirebaseAuthException catch (e) {
      throw _friendlyAuthError(e);
    } catch (e) {
      if (e is String) rethrow;
      throw 'An unexpected error occurred during login.';
    }
    return null;
  }

  Future<UserModel?> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      UserCredential result = await _auth
          .createUserWithEmailAndPassword(email: email, password: password)
          .timeout(_timeout, onTimeout: () => throw _timeoutMsg);
      User? user = result.user;
      if (user != null) {
        UserModel newUser = UserModel(
          id: user.uid,
          name: name,
          email: email,
          createdAt: DateTime.now().toIso8601String(),
        );
        await _firestore
            .collection('users')
            .doc(user.uid)
            .set(newUser.toJson())
            .timeout(_timeout, onTimeout: () => throw 'Timed out while saving user data.');
        return newUser;
      }
    } on FirebaseAuthException catch (e) {
      throw _friendlyAuthError(e);
    } catch (e) {
      if (e is String) rethrow;
      throw 'An unexpected error occurred during sign up.';
    }
    return null;
  }

  Future<UserModel?> getUserData(String uid) async {
    try {
      // Try fetching from server first.
      DocumentSnapshot doc = await _firestore
          .collection('users')
          .doc(uid)
          .get(const GetOptions(source: Source.server))
          .timeout(_timeout, onTimeout: () => throw 'Timed out while fetching user data.');
      if (doc.exists) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>);
      }
    } on FirebaseException catch (e) {
      // If server fetch fails for a transient reason, fall back to cache.
      try {
        DocumentSnapshot cached = await _firestore
            .collection('users')
            .doc(uid)
            .get(const GetOptions(source: Source.cache));
        if (cached.exists) {
          return UserModel.fromMap(cached.data() as Map<String, dynamic>);
        }
      } catch (_) {
        // Cache miss — surface the original error.
      }
      throw e.message ?? 'Could not retrieve user data.';
    } catch (e) {
      if (e is String) rethrow;
      throw 'An unexpected error occurred while fetching user data.';
    }
    return null;
  }

  /// Called on app start to restore the session.
  /// Force-refreshes the ID token before any Firestore read so that
  /// security rules (request.auth != null) are satisfied on Flutter Web.
  Future<UserModel?> checkAuthAndGetUser() async {
    final user = _auth.currentUser;
    if (user == null) return null;
    await user.getIdToken(true); // refresh token
    await Future.delayed(const Duration(milliseconds: 300));
    return await getUserData(user.uid);
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  User? get currentUser => _auth.currentUser;

  /// Converts FirebaseAuthException codes into user-friendly messages.
  String _friendlyAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'configuration-not-found':
        return 'Firebase is not configured correctly. Please enable Email/Password '
            'sign-in in Firebase Console and enable the Identity Toolkit API in '
            'Google Cloud Console for project "episcope-app".';
      case 'email-already-in-use':
        return 'An account already exists with this email address.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'weak-password':
        return 'Password must be at least 6 characters.';
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'too-many-requests':
        return 'Too many attempts. Please wait a moment and try again.';
      case 'network-request-failed':
        return 'Network error. Please check your internet connection.';
      default:
        return e.message ?? 'An unknown authentication error occurred. (${e.code})';
    }
  }
}
