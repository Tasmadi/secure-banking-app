import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  FlutterSecureStorage storage = FlutterSecureStorage();

  String tokenKey = 'secure_token';
  String phoneNumberKey = 'phone_number';
  String biometricKey = 'biometric_enabled';

  Future<void> saveSession({
    required String newToken,
    required String newPhoneNumber,
  }) async {
    await storage.write(
      key: tokenKey,
      value: newToken,
    );

    await storage.write(
      key: phoneNumberKey,
      value: newPhoneNumber,
    );
  }

  Future<String?> getToken() async {
    String? token = await storage.read(
      key: tokenKey,
    );

    return token;
  }

  Future<String?> getPhoneNumber() async {
    String? phoneNumber = await storage.read(
      key: phoneNumberKey,
    );

    return phoneNumber;
  }

  Future<bool> hasToken() async {
    String? token = await getToken();

    if (token == null || token.isEmpty) {
      return false;
    }

    return true;
  }

  Future<void> saveBiometricStatus(bool isEnabled) async {
    await storage.write(
      key: biometricKey,
      value: isEnabled.toString(),
    );
  }

  Future<bool> isBiometricEnabled() async {
    String? value = await storage.read(
      key: biometricKey,
    );

    if (value == 'true') {
      return true;
    }

    return false;
  }

  Future<void> clearSession() async {
    await storage.delete(
      key: tokenKey,
    );

    await storage.delete(
      key: phoneNumberKey,
    );
  }

  Future<void> clearAll() async {
    await storage.deleteAll();
  }
}
