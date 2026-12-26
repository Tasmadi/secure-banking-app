class SecurityStatus {
  bool isRooted;
  bool isEmulator;
  bool isDebugMode;
  bool isSignatureValid;
  bool isBiometricEnabled;
  bool isSecureStorageEnabled;
  bool isScreenshotBlockingEnabled;

  SecurityStatus({
    required this.isRooted,
    required this.isEmulator,
    required this.isDebugMode,
    required this.isSignatureValid,
    required this.isBiometricEnabled,
    required this.isSecureStorageEnabled,
    required this.isScreenshotBlockingEnabled,
  });

  bool get isDeviceSafe {
    if (isRooted) {
      return false;
    }

    if (!isSignatureValid) {
      return false;
    }

    return true;
  }

  bool get hasWarning {
    if (isEmulator) {
      return true;
    }

    if (isDebugMode) {
      return true;
    }

    if (!isBiometricEnabled) {
      return true;
    }

    if (!isSecureStorageEnabled) {
      return true;
    }

    if (!isScreenshotBlockingEnabled) {
      return true;
    }

    return false;
  }

  String getSecurityLevel() {
    if (!isDeviceSafe) {
      return 'خطرناک';
    }

    if (hasWarning) {
      return 'دارای هشدار';
    }

    return 'امن';
  }

  Map<String, dynamic> toJson() {
    return {
      'is_rooted': isRooted,
      'is_emulator': isEmulator,
      'is_debug_mode': isDebugMode,
      'is_signature_valid': isSignatureValid,
      'is_biometric_enabled': isBiometricEnabled,
      'is_secure_storage_enabled': isSecureStorageEnabled,
      'is_screenshot_blocking_enabled': isScreenshotBlockingEnabled,
    };
  }

  factory SecurityStatus.fromJson(Map<String, dynamic> json) {
    return SecurityStatus(
      isRooted: json['is_rooted'] ?? false,
      isEmulator: json['is_emulator'] ?? false,
      isDebugMode: json['is_debug_mode'] ?? false,
      isSignatureValid: json['is_signature_valid'] ?? true,
      isBiometricEnabled: json['is_biometric_enabled'] ?? false,
      isSecureStorageEnabled: json['is_secure_storage_enabled'] ?? false,
      isScreenshotBlockingEnabled:
          json['is_screenshot_blocking_enabled'] ?? false,
    );
  }
}
