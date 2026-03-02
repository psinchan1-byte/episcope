import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/colors.dart';
import '../../routes/app_routes.dart';
import '../../providers/auth_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // ── Safety Settings (local state; persist to Firestore/prefs as needed) ──
  bool _shareLiveLocation = false;
  bool _enableRiskAlerts = true;
  bool _nightTravelAlerts = true;

  // ── Travel Preferences ────────────────────────────────────────────────────
  String _travelMode = 'Car';
  String _safeRoute = 'Shortest Safe Route';

  final List<String> _travelModes = ['Car', 'Bike', 'Public Transport', 'Walking', 'Flight'];
  final List<String> _safeRoutes = [
    'Shortest Safe Route',
    'Avoid High-Risk Zones',
    'Scenic & Safe Route',
    'Ask Every Trip',
  ];

  // ── Controllers for editable fields ──────────────────────────────────────
  final _phoneCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _emergNameCtrl = TextEditingController();
  final _emergPhoneCtrl = TextEditingController();
  final _emergRelCtrl = TextEditingController();
  final _bloodCtrl = TextEditingController();
  final _medNotesCtrl = TextEditingController();

  bool _editingPersonal = false;
  bool _editingEmergency = false;

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _cityCtrl.dispose();
    _emergNameCtrl.dispose();
    _emergPhoneCtrl.dispose();
    _emergRelCtrl.dispose();
    _bloodCtrl.dispose();
    _medNotesCtrl.dispose();
    super.dispose();
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Helpers
  // ─────────────────────────────────────────────────────────────────────────

  String _initials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    if (parts.isNotEmpty && parts[0].isNotEmpty) return parts[0][0].toUpperCase();
    return '?';
  }

  void _showChangePasswordDialog() {
    final currentCtrl = TextEditingController();
    final newCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Change Password', style: TextStyle(fontWeight: FontWeight.w700)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _dialogField(currentCtrl, 'Current Password', obscure: true),
            const SizedBox(height: 12),
            _dialogField(newCtrl, 'New Password', obscure: true),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Password update coming soon!'),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
            child: const Text('Update', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _dialogField(TextEditingController ctrl, String label, {bool obscure = false}) {
    return TextField(
      controller: ctrl,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Build
  // ─────────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    // Guard: still checking auth
    if (auth.isCheckingAuth) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // Guard: no user after check — redirect
    if (auth.currentUser == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (r) => false);
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final user = auth.currentUser!;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(user.name),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  _sectionPersonal(user.name, user.email),
                  const SizedBox(height: 16),
                  _sectionEmergency(),
                  const SizedBox(height: 16),
                  _sectionSafetySettings(),
                  const SizedBox(height: 16),
                  _sectionTravelPreferences(),
                  const SizedBox(height: 16),
                  _sectionAccount(auth),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Sliver App Bar with avatar ────────────────────────────────────────────

  Widget _buildSliverAppBar(String name) {
    return SliverAppBar(
      expandedHeight: 220,
      pinned: true,
      backgroundColor: AppColors.primary,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1E40AF), Color(0xFF2563EB), Color(0xFF3B82F6)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 32),
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 12, spreadRadius: 2),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 44,
                    backgroundColor: Colors.white.withOpacity(0.2),
                    child: Text(
                      _initials(name),
                      style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  name,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.verified_user, size: 13, color: Colors.white70),
                      SizedBox(width: 4),
                      Text('Verified Traveller', style: TextStyle(fontSize: 12, color: Colors.white70)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Section: Personal Information ─────────────────────────────────────────

  Widget _sectionPersonal(String name, String email) {
    return _card(
      icon: Icons.person_outline_rounded,
      iconColor: AppColors.primary,
      title: 'Personal Information',
      trailing: _editToggleBtn(_editingPersonal, () => setState(() => _editingPersonal = !_editingPersonal)),
      children: [
        _infoRow(Icons.badge_outlined, 'Full Name', name),
        _infoRow(Icons.email_outlined, 'Email', email),
        _editingPersonal
            ? _editableRow(Icons.phone_outlined, 'Phone Number', _phoneCtrl, 'e.g. +91 9876543210')
            : _infoRow(Icons.phone_outlined, 'Phone Number', _phoneCtrl.text.isEmpty ? 'Not set' : _phoneCtrl.text),
        _editingPersonal
            ? _editableRow(Icons.location_city_outlined, 'City / Country', _cityCtrl, 'e.g. Mumbai, India')
            : _infoRow(Icons.location_city_outlined, 'City / Country', _cityCtrl.text.isEmpty ? 'Not set' : _cityCtrl.text),
        if (_editingPersonal) _saveBtn(() => setState(() => _editingPersonal = false)),
      ],
    );
  }

  // ── Section: Emergency Information ───────────────────────────────────────

  Widget _sectionEmergency() {
    return _card(
      icon: Icons.emergency_outlined,
      iconColor: AppColors.highRisk,
      title: 'Emergency Information',
      trailing: _editToggleBtn(_editingEmergency, () => setState(() => _editingEmergency = !_editingEmergency)),
      children: [
        _editingEmergency
            ? _editableRow(Icons.person_pin_outlined, 'Emergency Contact Name', _emergNameCtrl, 'e.g. Rahul Sharma')
            : _infoRow(Icons.person_pin_outlined, 'Emergency Contact Name',
                _emergNameCtrl.text.isEmpty ? 'Not set' : _emergNameCtrl.text),
        _editingEmergency
            ? _editableRow(Icons.phone_in_talk_outlined, 'Emergency Contact Phone', _emergPhoneCtrl, 'e.g. +91 9876543210')
            : _infoRow(Icons.phone_in_talk_outlined, 'Emergency Contact Phone',
                _emergPhoneCtrl.text.isEmpty ? 'Not set' : _emergPhoneCtrl.text),
        _editingEmergency
            ? _editableRow(Icons.favorite_outline, 'Relationship', _emergRelCtrl, 'e.g. Father, Friend')
            : _infoRow(Icons.favorite_outline, 'Relationship',
                _emergRelCtrl.text.isEmpty ? 'Not set' : _emergRelCtrl.text),
        _editingEmergency
            ? _editableRow(Icons.local_hospital_outlined, 'Blood Group', _bloodCtrl, 'e.g. O+, AB-')
            : _infoRow(Icons.local_hospital_outlined, 'Blood Group',
                _bloodCtrl.text.isEmpty ? 'Not set' : _bloodCtrl.text),
        _editingEmergency
            ? _editableRow(Icons.medical_information_outlined, 'Medical Notes (optional)', _medNotesCtrl,
                'e.g. Diabetic, Penicillin allergy', maxLines: 3)
            : _infoRow(Icons.medical_information_outlined, 'Medical Notes',
                _medNotesCtrl.text.isEmpty ? 'None' : _medNotesCtrl.text),
        if (_editingEmergency) _saveBtn(() => setState(() => _editingEmergency = false)),
      ],
    );
  }

  // ── Section: Safety Settings ─────────────────────────────────────────────

  Widget _sectionSafetySettings() {
    return _card(
      icon: Icons.shield_outlined,
      iconColor: AppColors.lowRisk,
      title: 'Safety Settings',
      children: [
        _switchRow(
          Icons.my_location_outlined,
          'Share Live Location',
          'Share location during trips for safety',
          _shareLiveLocation,
          (v) => setState(() => _shareLiveLocation = v),
          activeColor: AppColors.lowRisk,
        ),
        _divider(),
        _switchRow(
          Icons.notifications_active_outlined,
          'Enable Risk Alerts',
          'Get notified about high-risk areas',
          _enableRiskAlerts,
          (v) => setState(() => _enableRiskAlerts = v),
        ),
        _divider(),
        _switchRow(
          Icons.nightlight_outlined,
          'Night Travel Alerts',
          'Extra alerts when travelling after 10 PM',
          _nightTravelAlerts,
          (v) => setState(() => _nightTravelAlerts = v),
          activeColor: AppColors.moderateRisk,
        ),
      ],
    );
  }

  // ── Section: Travel Preferences ───────────────────────────────────────────

  Widget _sectionTravelPreferences() {
    return _card(
      icon: Icons.travel_explore_outlined,
      iconColor: AppColors.secondaryTeal,
      title: 'Travel Preferences',
      children: [
        _dropdownRow(
          Icons.directions_car_outlined,
          'Preferred Travel Mode',
          _travelMode,
          _travelModes,
          (v) => setState(() => _travelMode = v!),
        ),
        _divider(),
        _dropdownRow(
          Icons.alt_route_outlined,
          'Default Safe Route',
          _safeRoute,
          _safeRoutes,
          (v) => setState(() => _safeRoute = v!),
        ),
      ],
    );
  }

  // ── Section: Account ─────────────────────────────────────────────────────

  Widget _sectionAccount(AuthProvider auth) {
    return _card(
      icon: Icons.manage_accounts_outlined,
      iconColor: AppColors.textSecondary,
      title: 'Account',
      children: [
        // Change Password
        ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.lock_reset_outlined, color: AppColors.primary, size: 20),
          ),
          title: const Text('Change Password',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textBody)),
          subtitle: const Text('Update your account password',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          onTap: _showChangePasswordDialog,
        ),
        _divider(),
        // Logout — uses existing auth.logout() only
        ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.highRisk.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.logout_rounded, color: AppColors.highRisk, size: 20),
          ),
          title: const Text('Logout',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.highRisk)),
          subtitle: const Text('Sign out of your account',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          onTap: () async {
            final confirmed = await showDialog<bool>(
              context: context,
              builder: (_) => AlertDialog(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                title: const Text('Logout', style: TextStyle(fontWeight: FontWeight.w700)),
                content: const Text('Are you sure you want to sign out?'),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.highRisk,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('Logout', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            );
            if (confirmed == true && mounted) {
              await auth.logout(); // existing logout logic — untouched
              if (mounted) {
                Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (r) => false);
              }
            }
          },
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Reusable Widget Builders
  // ─────────────────────────────────────────────────────────────────────────

  Widget _card({
    required IconData icon,
    required Color iconColor,
    required String title,
    required List<Widget> children,
    Widget? trailing,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: iconColor, size: 18),
                ),
                const SizedBox(width: 10),
                Text(title,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w800,
                        color: AppColors.textHeading, letterSpacing: 0.3)),
                const Spacer(),
                if (trailing != null) trailing,
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.border),
          ...children,
          const SizedBox(height: 4),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.w500)),
                const SizedBox(height: 2),
                Text(value, style: const TextStyle(fontSize: 15, color: AppColors.textBody, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _editableRow(IconData icon, String label, TextEditingController ctrl,
      String hint, {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 14),
            child: Icon(icon, size: 18, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: ctrl,
              maxLines: maxLines,
              style: const TextStyle(fontSize: 15, color: AppColors.textBody),
              decoration: InputDecoration(
                labelText: label,
                hintText: hint,
                hintStyle: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                labelStyle: const TextStyle(fontSize: 12, color: AppColors.primary),
                isDense: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _switchRow(IconData icon, String title, String subtitle, bool value,
      ValueChanged<bool> onChanged, {Color activeColor = AppColors.primary}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 20, color: value ? activeColor : AppColors.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textBody)),
                Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeColor: activeColor,
          ),
        ],
      ),
    );
  }

  Widget _dropdownRow(IconData icon, String label, String value, List<String> items,
      ValueChanged<String?> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.secondaryTeal),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                DropdownButtonFormField<String>(
                  value: value,
                  items: items
                      .map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 14))))
                      .toList(),
                  onChanged: onChanged,
                  isDense: true,
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: AppColors.secondaryTeal, width: 1.5),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _editToggleBtn(bool editing, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: editing ? AppColors.primary.withOpacity(0.1) : AppColors.border,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(editing ? Icons.close : Icons.edit_outlined,
                size: 13, color: editing ? AppColors.primary : AppColors.textSecondary),
            const SizedBox(width: 4),
            Text(editing ? 'Cancel' : 'Edit',
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: editing ? AppColors.primary : AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }

  Widget _saveBtn(VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: onTap,
          icon: const Icon(Icons.check, size: 16, color: Colors.white),
          label: const Text('Save Changes', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            padding: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      ),
    );
  }

  Widget _divider() => const Divider(height: 1, indent: 16, endIndent: 16, color: AppColors.border);
}
