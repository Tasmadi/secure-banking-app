import '../models/security_status.dart';
import '../services/device_integrity_service.dart';
import '../services/secure_storage_service.dart';
import '../utils/app_routes.dart';

class SplashPresenter {
  DeviceIntegrityService deviceIntegrityService;
  SecureStorageService secureStorageService;

  SplashPresenter({
    required this.deviceIntegrityService,
    required this.secureStorageService,
  });

  Future<SecurityStatus> checkSecurity() async {
    SecurityStatus status = await deviceIntegrityService.checkDeviceSecurity();

    return status;
  }

  Future<bool> hasSavedSession() async {
    bool hasToken = await secureStorageService.hasToken();

    return hasToken;
  }

  Future<String> getNextRoute() async {
    SecurityStatus status = await checkSecurity();
    bool hasSession = await hasSavedSession();

    if (!status.isDeviceSafe) {
      return AppRoutes.securityReport;
    }

    if (hasSession) {
      return AppRoutes.biometric;
    }

    return AppRoutes.login;
  }
}
