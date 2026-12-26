import '../models/security_status.dart';
import '../services/biometric_service.dart';
import '../services/device_integrity_service.dart';
import '../services/screenshot_service.dart';
import '../services/secure_storage_service.dart';

class SecurityReportPresenter {
  DeviceIntegrityService deviceIntegrityService;
  BiometricService biometricService;
  SecureStorageService secureStorageService;
  ScreenshotService screenshotService;

  SecurityReportPresenter({
    required this.deviceIntegrityService,
    required this.biometricService,
    required this.secureStorageService,
    required this.screenshotService,
  });

  Future<SecurityStatus> loadSecurityStatus() async {
    SecurityStatus deviceStatus =
        await deviceIntegrityService.checkDeviceSecurity();

    bool biometricAvailable = await biometricService.isBiometricAvailable();
    bool hasSecureToken = await secureStorageService.hasToken();
    bool screenshotBlockingEnabled = screenshotService.getSecureModeStatus();

    SecurityStatus finalStatus = SecurityStatus(
      isRooted: deviceStatus.isRooted,
      isEmulator: deviceStatus.isEmulator,
      isDebugMode: deviceStatus.isDebugMode,
      isSignatureValid: deviceStatus.isSignatureValid,
      isBiometricEnabled: biometricAvailable,
      isSecureStorageEnabled: hasSecureToken,
      isScreenshotBlockingEnabled: screenshotBlockingEnabled,
    );

    return finalStatus;
  }
}
