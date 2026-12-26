import '../presenters/auth_presenter.dart';
import '../presenters/security_report_presenter.dart';
import '../presenters/splash_presenter.dart';
import 'biometric_service.dart';
import 'device_integrity_service.dart';
import 'otp_service.dart';
import 'screenshot_service.dart';
import 'secure_storage_service.dart';
import 'signature_service.dart';

class ServiceLocator {
  static SignatureService signatureService = SignatureService();

  static DeviceIntegrityService deviceIntegrityService = DeviceIntegrityService(
    signatureService: signatureService,
  );

  static OtpService otpService = OtpService();

  static BiometricService biometricService = BiometricService();

  static SecureStorageService secureStorageService = SecureStorageService();

  static ScreenshotService screenshotService = ScreenshotService();

  static SplashPresenter splashPresenter = SplashPresenter(
    deviceIntegrityService: deviceIntegrityService,
    secureStorageService: secureStorageService,
  );

  static AuthPresenter authPresenter = AuthPresenter(
    otpService: otpService,
    biometricService: biometricService,
    secureStorageService: secureStorageService,
  );

  static SecurityReportPresenter securityReportPresenter =
      SecurityReportPresenter(
    deviceIntegrityService: deviceIntegrityService,
    biometricService: biometricService,
    secureStorageService: secureStorageService,
    screenshotService: screenshotService,
  );
}
