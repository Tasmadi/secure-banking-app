import '../services/biometric_service.dart';
import '../services/otp_service.dart';
import '../services/secure_storage_service.dart';

class AuthPresenter {
  OtpService otpService;
  BiometricService biometricService;
  SecureStorageService secureStorageService;

  String phoneNumber = '';

  AuthPresenter({
    required this.otpService,
    required this.biometricService,
    required this.secureStorageService,
  });

  Future<String> sendOtp(String newPhoneNumber) async {
    phoneNumber = newPhoneNumber;

    String otp = await otpService.sendOtp(
      newPhoneNumber,
    );

    return otp;
  }

  Future<bool> verifyOtp(String otp) async {
    bool isValid = await otpService.verifyOtp(
      otp,
    );

    if (isValid) {
      await secureStorageService.saveSession(
        newToken: 'secure_token_for_$phoneNumber',
        newPhoneNumber: phoneNumber,
      );

      await secureStorageService.saveBiometricStatus(
        true,
      );
    }

    return isValid;
  }

  String getCurrentOtp() {
    String otp = otpService.getCurrentOtp();

    return otp;
  }

  Future<bool> authenticateWithBiometric() async {
    bool biometricEnabled = await secureStorageService.isBiometricEnabled();

    if (!biometricEnabled) {
      return false;
    }

    bool biometricAvailable = await biometricService.isBiometricAvailable();

    if (!biometricAvailable) {
      return false;
    }

    bool isAuthenticated = await biometricService.authenticate();

    return isAuthenticated;
  }

  Future<bool> hasSavedSession() async {
    bool hasToken = await secureStorageService.hasToken();

    return hasToken;
  }

  Future<String?> getSavedPhoneNumber() async {
    String? savedPhoneNumber = await secureStorageService.getPhoneNumber();

    return savedPhoneNumber;
  }

  Future<void> logout() async {
    otpService.clearOtp();

    await secureStorageService.clearSession();
  }
}
