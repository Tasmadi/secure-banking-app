import 'package:flutter/services.dart';

class ScreenshotService {
  MethodChannel channel = MethodChannel(
    'secure_banking_app/screenshot',
  );

  bool isSecureModeEnabled = false;

  Future<void> enableSecureMode() async {
    try {
      await channel.invokeMethod(
        'enableSecureMode',
      );

      isSecureModeEnabled = true;
    } catch (error) {
      isSecureModeEnabled = false;
    }
  }

  Future<void> disableSecureMode() async {
    try {
      await channel.invokeMethod(
        'disableSecureMode',
      );

      isSecureModeEnabled = false;
    } catch (error) {
      isSecureModeEnabled = false;
    }
  }

  bool getSecureModeStatus() {
    return isSecureModeEnabled;
  }
}
