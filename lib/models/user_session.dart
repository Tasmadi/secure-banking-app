class UserSession {
  String phoneNumber;
  String token;
  bool isLoggedIn;
  bool biometricEnabled;

  UserSession({
    required this.phoneNumber,
    required this.token,
    required this.isLoggedIn,
    required this.biometricEnabled,
  });

  Map<String, dynamic> toJson() {
    return {
      'phone_number': phoneNumber,
      'token': token,
      'is_logged_in': isLoggedIn,
      'biometric_enabled': biometricEnabled,
    };
  }

  factory UserSession.fromJson(Map<String, dynamic> json) {
    return UserSession(
      phoneNumber: json['phone_number'] ?? '',
      token: json['token'] ?? '',
      isLoggedIn: json['is_logged_in'] ?? false,
      biometricEnabled: json['biometric_enabled'] ?? false,
    );
  }

  bool isValid() {
    if (!isLoggedIn) {
      return false;
    }

    if (token.isEmpty) {
      return false;
    }

    if (phoneNumber.isEmpty) {
      return false;
    }

    return true;
  }
}
