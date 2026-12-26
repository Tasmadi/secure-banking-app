import 'package:local_auth/local_auth.dart';

class BiometricService {
  LocalAuthentication authentication = LocalAuthentication();

  Future<bool> isDeviceSupported() async {
    try {
      bool isSupported = await authentication.isDeviceSupported();
      return isSupported;
    } catch (error) {
      return false;
    }
  }

  Future<bool> canCheckBiometrics() async {
    try {
      bool canCheck = await authentication.canCheckBiometrics;
      return canCheck;
    } catch (error) {
      return false;
    }
  }

  Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      List<BiometricType> biometrics =
          await authentication.getAvailableBiometrics();

      return biometrics;
    } catch (error) {
      return [];
    }
  }

  Future<bool> isBiometricAvailable() async {
    bool deviceSupported = await isDeviceSupported();
    bool canCheck = await canCheckBiometrics();
    List<BiometricType> biometrics = await getAvailableBiometrics();

    if (!deviceSupported) {
      return false;
    }

    if (!canCheck) {
      return false;
    }

    if (biometrics.isEmpty) {
      return false;
    }

    return true;
  }

  Future<bool> authenticate() async {
    try {
      bool result = await authentication.authenticate(
        localizedReason: 'برای ورود به حساب بانکی، هویت خود را تایید کنید',
        options: AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: false,
        ),
      );

      return result;
    } catch (error) {
      return false;
    }
  }

  Future<bool> authenticateWithBiometricOnly() async {
    try {
      bool result = await authentication.authenticate(
        localizedReason: 'برای ورود امن، اثر انگشت یا تشخیص چهره را تایید کنید',
        options: AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );

      return result;
    } catch (error) {
      return false;
    }
  }
}