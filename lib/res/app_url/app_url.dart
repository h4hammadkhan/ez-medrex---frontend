class AppUrl {
  static const String baseUrl = "https://api.ezmedrex.com/api/v1";
  // "https://1x35v509-8000.asse.devtunnels.ms/api/v1";
  // "https://qw2fl54s-8000.asse.devtunnels.ms/api/v1";

  static const String imageUrl = "https://api.ezmedrex.com/src/public/uploads/";
  // "https://qw2fl54s-8000.asse.devtunnels.ms/src/public/uploads/";

  static const String socketUrl = "https://api.ezmedrex.com/";
  // "https://1x35v509-8000.asse.devtunnels.ms/";

  //Auth user and Vendor URLs
  static const String signup = "$baseUrl/auth/signup";
  static const String verifyOtp = "$baseUrl/auth/verify-otp";
  static const String login = "$baseUrl/auth/login";
  static const String socialLogin = "$baseUrl/auth/social-login";
  static const String asnwerVerification =
      "$baseUrl/questions/asnwer-verification";

  static const String sendOtp = "$baseUrl/auth/send-otp";
  static const String changePassword = "$baseUrl/auth/change-password";
  static const String resetPassword = "$baseUrl/auth/reset-password";
  static const String createProfile = "$baseUrl/auth/create-profile";
  static const String createTicket = "$baseUrl/ticket/submitTicket";

  // Security Questions
  static const String getSecurityQuestions = "$baseUrl/questions/get-questions";
  static const String submitSecurityQuestions =
      "$baseUrl/questions/submit-answers";

  static const String forgotPassword = "$baseUrl/otp/send-otp";
  static const String verifyForgotOtp = "$baseUrl/otp/verify-fogot-otp";
  static const String updateUserProfile = "$baseUrl/auth/update-profile";
  static const String verifyToken = "$baseUrl/auth/autoLogin";
  static const String toggleNotification = "$baseUrl/auth/toggle-notification";
  static const String deleteAccount = "$baseUrl/auth/deleteUser";
  static const String logout = "$baseUrl/auth/logout";
  // credentials
  static const String createCredentials =
      "$baseUrl/credentials/create-credentials";
  static const String getCredentials = "$baseUrl/credentials/get-credentials";
  static const String searchCredentials =
      "$baseUrl/credentials/search-credential?search=";

  static String deleteCredential(String credId) {
    return "$baseUrl/credentials/delete-credentials/$credId";
  }

  static String updateCredential(String credId) {
    return "$baseUrl/credentials/update-credentials/$credId";
  }

  static String getCredentialById(String credId) {
    return "$baseUrl/credentials/credentials/get-credentials/$credId";
  }
}
