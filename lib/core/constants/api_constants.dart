class ApiConstants {
  static const String baseUrl = 'https://api.episcope.org/v1';
  static const String authEndpoint = '$baseUrl/auth';
  static const String signUpEndpoint = '$authEndpoint/signup';
  static const String signInEndpoint = '$authEndpoint/signin';
  static const String diseasesEndpoint = '$baseUrl/diseases';
  static const String countriesEndpoint = '$baseUrl/countries';
  static const String networkEndpoint = '$baseUrl/transmission-network';
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
