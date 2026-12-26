import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';

import '../models/security_status.dart';
import 'signature_service.dart';

class DeviceIntegrityService {
  SignatureService signatureService;
  DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();

  DeviceIntegrityService({
    required this.signatureService,
  });

  Future<bool> isRooted() async {
    if (!Platform.isAndroid) {
      return false;
    }

    List<String> suspiciousPaths = [
      '/system/app/Superuser.apk',
      '/sbin/su',
      '/system/bin/su',
      '/system/xbin/su',
      '/data/local/xbin/su',
      '/data/local/bin/su',
      '/system/sd/xbin/su',
      '/system/bin/failsafe/su',
      '/data/local/su',
      '/su/bin/su',
    ];

    for (String path in suspiciousPaths) {
      bool exists = await File(path).exists();

      if (exists) {
        return true;
      }
    }

    try {
      ProcessResult result = await Process.run(
        'which',
        ['su'],
      );

      if (result.exitCode == 0) {
        return true;
      }
    } catch (error) {
      return false;
    }

    return false;
  }

  Future<bool> isEmulator() async {
    if (!Platform.isAndroid) {
      return false;
    }

    try {
      AndroidDeviceInfo androidInfo = await deviceInfoPlugin.androidInfo;

      String brand = androidInfo.brand.toLowerCase();
      String device = androidInfo.device.toLowerCase();
      String hardware = androidInfo.hardware.toLowerCase();
      String model = androidInfo.model.toLowerCase();
      String product = androidInfo.product.toLowerCase();
      String fingerprint = androidInfo.fingerprint.toLowerCase();

      if (!androidInfo.isPhysicalDevice) {
        return true;
      }

      if (brand.contains('generic') ||
          device.contains('generic') ||
          hardware.contains('goldfish') ||
          hardware.contains('ranchu') ||
          model.contains('sdk') ||
          model.contains('emulator') ||
          product.contains('sdk') ||
          fingerprint.contains('generic')) {
        return true;
      }

      return false;
    } catch (error) {
      return false;
    }
  }

  Future<bool> isDebugMode() async {
    if (kDebugMode) {
      return true;
    }

    return false;
  }

  Future<SecurityStatus> checkDeviceSecurity() async {
    bool rooted = await isRooted();
    bool emulator = await isEmulator();
    bool debugMode = await isDebugMode();
    bool signatureValid = await signatureService.isSignatureValid();

    SecurityStatus status = SecurityStatus(
      isRooted: rooted,
      isEmulator: emulator,
      isDebugMode: debugMode,
      isSignatureValid: signatureValid,
      isBiometricEnabled: false,
      isSecureStorageEnabled: false,
      isScreenshotBlockingEnabled: false,
    );

    return status;
  }
}
