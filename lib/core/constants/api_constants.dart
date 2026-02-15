class ApiConstants {
  static const String baseUrl = 'https://python.sicsglobal.com/drapp_api/api/doctors';

  // Auth
  static const String requestOtp = '$baseUrl/request-otp';
  static const String verifyOtp = '$baseUrl/verify-otp';

  // Profile
  static const String register = '$baseUrl/register';
  static const String profile = '$baseUrl/profile';
  static const String timings = '$baseUrl/timings';
}
