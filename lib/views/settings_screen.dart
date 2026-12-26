import 'package:flutter/material.dart';

import '../services/service_locator.dart';
import '../utils/app_colors.dart';
import '../utils/app_routes.dart';
import '../utils/app_strings.dart';
import '../widgets/custom_button.dart';

class SettingsScreen extends StatefulWidget {
  SettingsScreen({
    super.key,
  });

  @override
  State<SettingsScreen> createState() {
    return _SettingsScreenState();
  }
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool isLoading = false;
  bool biometricEnabled = false;
  String phoneNumber = '';

  @override
  void initState() {
    super.initState();

    loadSettings();
  }

  Future<void> loadSettings() async {
    bool savedBiometricStatus =
        await ServiceLocator.secureStorageService.isBiometricEnabled();

    String? savedPhoneNumber =
        await ServiceLocator.secureStorageService.getPhoneNumber();

    setState(() {
      biometricEnabled = savedBiometricStatus;
      phoneNumber = savedPhoneNumber ?? '';
    });
  }

  Future<void> changeBiometricStatus(bool value) async {
    await ServiceLocator.secureStorageService.saveBiometricStatus(
      value,
    );

    setState(() {
      biometricEnabled = value;
    });
  }

  Future<void> logout() async {
    setState(() {
      isLoading = true;
    });

    await ServiceLocator.authPresenter.logout();

    setState(() {
      isLoading = false;
    });

    if (!mounted) {
      return;
    }

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.login,
      (route) => false,
    );
  }

  void openSecurityReport() {
    Navigator.pushNamed(
      context,
      AppRoutes.securityReport,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          AppStrings.settingsTitle,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(
            20,
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(
                  20,
                ),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(
                    22,
                  ),
                  border: Border.all(
                    color: AppColors.lightGrey,
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(
                          24,
                        ),
                      ),
                      child: Icon(
                        Icons.person,
                        size: 42,
                        color: AppColors.primary,
                      ),
                    ),
                    SizedBox(
                      height: 14,
                    ),
                    Text(
                      phoneNumber.isEmpty ? 'کاربر بانک امن' : phoneNumber,
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      height: 6,
                    ),
                    Text(
                      'حساب فعال',
                      style: TextStyle(
                        color: AppColors.success,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              _buildSettingItem(
                title: 'ورود بیومتریک',
                subtitle: biometricEnabled
                    ? 'ورود با اثر انگشت یا چهره فعال است.'
                    : 'ورود بیومتریک غیرفعال است.',
                icon: Icons.fingerprint,
                trailing: Switch(
                  value: biometricEnabled,
                  activeColor: AppColors.primary,
                  onChanged: changeBiometricStatus,
                ),
              ),
              _buildSettingItem(
                title: 'فضای ذخیره‌سازی امن',
                subtitle:
                    'توکن ورود و اطلاعات حساس در Secure Storage نگهداری می‌شود.',
                icon: Icons.lock,
                trailing: Icon(
                  Icons.check_circle,
                  color: AppColors.success,
                ),
              ),
              _buildSettingItem(
                title: 'جلوگیری از Screenshot',
                subtitle: 'در صفحه‌های حساس، گرفتن Screenshot محدود می‌شود.',
                icon: Icons.screenshot_monitor,
                trailing: Icon(
                  Icons.security,
                  color: AppColors.primary,
                ),
              ),
              _buildSettingItem(
                title: 'گزارش امنیتی',
                subtitle: 'مشاهده وضعیت Root، Emulator، Debug و Signature.',
                icon: Icons.admin_panel_settings,
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                  color: AppColors.grey,
                ),
                onTap: openSecurityReport,
              ),
              SizedBox(
                height: 24,
              ),
              CustomButton(
                title: AppStrings.logout,
                onPressed: logout,
                isLoading: isLoading,
                icon: Icons.logout,
                backgroundColor: AppColors.danger,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required String title,
    required String subtitle,
    required IconData icon,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: EdgeInsets.only(
        bottom: 12,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(
          18,
        ),
        border: Border.all(
          color: AppColors.lightGrey,
        ),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        leading: Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: BorderRadius.circular(
              14,
            ),
          ),
          child: Icon(
            icon,
            color: AppColors.primary,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: AppColors.black,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: EdgeInsets.only(
            top: 5,
          ),
          child: Text(
            subtitle,
            style: TextStyle(
              color: AppColors.grey,
              fontSize: 12,
              height: 1.5,
            ),
          ),
        ),
        trailing: trailing,
      ),
    );
  }
}
