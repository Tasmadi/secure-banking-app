import 'package:flutter/material.dart';

import '../models/security_status.dart';
import '../services/service_locator.dart';
import '../utils/app_colors.dart';
import '../utils/app_strings.dart';
import '../widgets/security_status_tile.dart';

class SecurityReportScreen extends StatefulWidget {
  SecurityReportScreen({
    super.key,
  });

  @override
  State<SecurityReportScreen> createState() {
    return _SecurityReportScreenState();
  }
}

class _SecurityReportScreenState extends State<SecurityReportScreen> {
  SecurityStatus? securityStatus;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    enableSecureMode();
    loadSecurityStatus();
  }

  Future<void> enableSecureMode() async {
    await ServiceLocator.screenshotService.enableSecureMode();
  }

  Future<void> disableSecureMode() async {
    await ServiceLocator.screenshotService.disableSecureMode();
  }

  Future<void> loadSecurityStatus() async {
    SecurityStatus status =
        await ServiceLocator.securityReportPresenter.loadSecurityStatus();

    setState(() {
      securityStatus = status;
      isLoading = false;
    });
  }

  @override
  void dispose() {
    disableSecureMode();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          AppStrings.securityReportTitle,
        ),
      ),
      body: isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            )
          : SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(
                  20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSummaryCard(),
                    SizedBox(
                      height: 22,
                    ),
                    Text(
                      AppStrings.securityReportSubtitle,
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      height: 14,
                    ),
                    SecurityStatusTile(
                      title: AppStrings.rootedDevice,
                      subtitle: securityStatus!.isRooted
                          ? 'دستگاه Root شده است و برای اجرای برنامه بانکی امن نیست.'
                          : 'نشانه‌ای از Root بودن دستگاه پیدا نشد.',
                      isSafe: !securityStatus!.isRooted,
                      isWarning: false,
                      icon: Icons.admin_panel_settings,
                    ),
                    SecurityStatusTile(
                      title: AppStrings.emulatorDetection,
                      subtitle: securityStatus!.isEmulator
                          ? 'برنامه روی Emulator اجرا شده است.'
                          : 'برنامه روی دستگاه فیزیکی اجرا شده است.',
                      isSafe: !securityStatus!.isEmulator,
                      isWarning: securityStatus!.isEmulator,
                      icon: Icons.phone_android,
                    ),
                    SecurityStatusTile(
                      title: AppStrings.debugMode,
                      subtitle: securityStatus!.isDebugMode
                          ? 'برنامه در حالت Debug اجرا شده است.'
                          : 'برنامه در حالت Release اجرا شده است.',
                      isSafe: !securityStatus!.isDebugMode,
                      isWarning: securityStatus!.isDebugMode,
                      icon: Icons.bug_report,
                    ),
                    SecurityStatusTile(
                      title: AppStrings.signatureValidation,
                      subtitle: securityStatus!.isSignatureValid
                          ? 'امضای برنامه معتبر است.'
                          : 'امضای برنامه نامعتبر است و احتمال تغییر برنامه وجود دارد.',
                      isSafe: securityStatus!.isSignatureValid,
                      isWarning: false,
                      icon: Icons.verified,
                    ),
                    SecurityStatusTile(
                      title: AppStrings.biometricStatus,
                      subtitle: securityStatus!.isBiometricEnabled
                          ? 'احراز هویت بیومتریک روی دستگاه فعال است.'
                          : 'احراز هویت بیومتریک فعال یا در دسترس نیست.',
                      isSafe: securityStatus!.isBiometricEnabled,
                      isWarning: !securityStatus!.isBiometricEnabled,
                      icon: Icons.fingerprint,
                    ),
                    SecurityStatusTile(
                      title: AppStrings.secureStorageStatus,
                      subtitle: securityStatus!.isSecureStorageEnabled
                          ? 'توکن ورود در فضای امن ذخیره شده است.'
                          : 'توکن امنی برای کاربر ذخیره نشده است.',
                      isSafe: securityStatus!.isSecureStorageEnabled,
                      isWarning: !securityStatus!.isSecureStorageEnabled,
                      icon: Icons.lock,
                    ),
                    SecurityStatusTile(
                      title: AppStrings.screenshotBlocking,
                      subtitle: securityStatus!.isScreenshotBlockingEnabled
                          ? 'جلوگیری از Screenshot برای صفحه‌های حساس فعال است.'
                          : 'جلوگیری از Screenshot فعال نیست یا هنوز Native آماده نشده است.',
                      isSafe: securityStatus!.isScreenshotBlockingEnabled,
                      isWarning: !securityStatus!.isScreenshotBlockingEnabled,
                      icon: Icons.screenshot_monitor,
                    ),
                    SizedBox(
                      height: 16,
                    ),
                    _buildNoteCard(),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildSummaryCard() {
    String level = securityStatus!.getSecurityLevel();
    Color levelColor = getLevelColor(level);
    IconData levelIcon = getLevelIcon(level);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(
        22,
      ),
      decoration: BoxDecoration(
        color: levelColor,
        borderRadius: BorderRadius.circular(
          24,
        ),
        boxShadow: [
          BoxShadow(
            color: levelColor.withOpacity(
              0.25,
            ),
            blurRadius: 18,
            offset: Offset(
              0,
              8,
            ),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            levelIcon,
            color: AppColors.white,
            size: 54,
          ),
          SizedBox(
            height: 14,
          ),
          Text(
            'سطح امنیت برنامه',
            style: TextStyle(
              color: AppColors.white.withOpacity(
                0.85,
              ),
              fontSize: 14,
            ),
          ),
          SizedBox(
            height: 8,
          ),
          Text(
            level,
            style: TextStyle(
              color: AppColors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: 12,
          ),
          Text(
            getLevelDescription(level),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.white.withOpacity(
                0.92,
              ),
              fontSize: 13,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoteCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(
        16,
      ),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(
          18,
        ),
      ),
      child: Text(
        'در این نسخه، بررسی روت بودن دستگاه، تشخیص شبیه‌ساز، بررسی حالت دیباگ، اعتبارسنجی امضای برنامه، احراز هویت بیومتریک، ذخیره‌سازی امن و جلوگیری از تصویربرداری از صفحه پیاده‌سازی شده است. اعتبارسنجی امضا و جلوگیری از تصویربرداری با استفاده از کد native اندروید انجام می‌شود.',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: AppColors.primaryDark,
          fontSize: 13,
          height: 1.6,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Color getLevelColor(String level) {
    if (level == AppStrings.danger || level == 'خطرناک') {
      return AppColors.danger;
    }

    if (level == AppStrings.warning || level == 'دارای هشدار') {
      return AppColors.warning;
    }

    return AppColors.success;
  }

  IconData getLevelIcon(String level) {
    if (level == AppStrings.danger || level == 'خطرناک') {
      return Icons.dangerous;
    }

    if (level == AppStrings.warning || level == 'دارای هشدار') {
      return Icons.warning;
    }

    return Icons.verified_user;
  }

  String getLevelDescription(String level) {
    if (level == AppStrings.danger || level == 'خطرناک') {
      return 'دستگاه یا برنامه شرایط لازم برای اجرای امن برنامه بانکی را ندارد.';
    }

    if (level == AppStrings.warning || level == 'دارای هشدار') {
      return 'برنامه قابل اجرا است، اما چند هشدار امنیتی وجود دارد.';
    }

    return 'وضعیت امنیتی برنامه و دستگاه مناسب است.';
  }
}
