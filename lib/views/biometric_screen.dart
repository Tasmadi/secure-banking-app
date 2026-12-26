import 'package:flutter/material.dart';

import '../services/service_locator.dart';
import '../utils/app_colors.dart';
import '../utils/app_routes.dart';
import '../utils/app_strings.dart';
import '../widgets/custom_button.dart';

class BiometricScreen extends StatefulWidget {
  BiometricScreen({
    super.key,
  });

  @override
  State<BiometricScreen> createState() {
    return _BiometricScreenState();
  }
}

class _BiometricScreenState extends State<BiometricScreen> {
  bool isLoading = false;
  String? errorText;

  Future<void> authenticate() async {
    setState(() {
      isLoading = true;
      errorText = null;
    });

    bool result =
        await ServiceLocator.authPresenter.authenticateWithBiometric();

    setState(() {
      isLoading = false;
    });

    if (!mounted) {
      return;
    }

    if (result) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.home,
        (route) => false,
      );
    } else {
      setState(() {
        errorText = AppStrings.biometricError;
      });
    }
  }

  Future<void> logout() async {
    await ServiceLocator.authPresenter.logout();

    if (!mounted) {
      return;
    }

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.login,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(
            24,
          ),
          child: Column(
            children: [
              SizedBox(
                height: 40,
              ),
              Container(
                width: 112,
                height: 112,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(
                    36,
                  ),
                ),
                child: Icon(
                  Icons.fingerprint,
                  size: 70,
                  color: AppColors.primary,
                ),
              ),
              SizedBox(
                height: 34,
              ),
              Text(
                AppStrings.biometricTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                AppStrings.biometricSubtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.grey,
                  fontSize: 15,
                  height: 1.6,
                ),
              ),
              SizedBox(
                height: 34,
              ),
              if (errorText != null)
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(
                    bottom: 18,
                  ),
                  padding: EdgeInsets.all(
                    14,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.danger.withOpacity(
                      0.08,
                    ),
                    borderRadius: BorderRadius.circular(
                      14,
                    ),
                    border: Border.all(
                      color: AppColors.danger.withOpacity(
                        0.25,
                      ),
                    ),
                  ),
                  child: Text(
                    errorText!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.danger,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              CustomButton(
                title: AppStrings.biometricButton,
                onPressed: authenticate,
                isLoading: isLoading,
                icon: Icons.verified_user,
              ),
              SizedBox(
                height: 14,
              ),
              TextButton(
                onPressed: logout,
                child: Text(
                  'ورود با شماره دیگر',
                  style: TextStyle(
                    color: AppColors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 12),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, AppRoutes.home);
                },
                child: Text(
                  'ورود آزمایشی در شبیه‌ساز',
                  style: TextStyle(color: AppColors.grey),
                ),
              ),
              Spacer(),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(
                  16,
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
                child: Column(
                  children: [
                    Icon(
                      Icons.security,
                      color: AppColors.success,
                      size: 30,
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      'ورود بیومتریک برای افزایش امنیت حساب فعال شده است.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: 14,
                        height: 1.6,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(
                      height: 6,
                    ),
                    Text(
                      'در صورت تایید هویت، وارد صفحه اصلی حساب می‌شوید.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.grey,
                        fontSize: 12,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
