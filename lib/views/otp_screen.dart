import 'package:flutter/material.dart';

import '../services/service_locator.dart';
import '../utils/app_colors.dart';
import '../utils/app_routes.dart';
import '../utils/app_strings.dart';
import '../widgets/custom_button.dart';

class OtpScreen extends StatefulWidget {
  OtpScreen({
    super.key,
  });

  @override
  State<OtpScreen> createState() {
    return _OtpScreenState();
  }
}

class _OtpScreenState extends State<OtpScreen> {
  TextEditingController otpController = TextEditingController();

  bool isLoading = false;
  bool isResending = false;
  String? errorText;

  @override
  void initState() {
    super.initState();

    enableSecureMode();
  }

  Future<void> enableSecureMode() async {
    await ServiceLocator.screenshotService.enableSecureMode();
  }

  Future<void> disableSecureMode() async {
    await ServiceLocator.screenshotService.disableSecureMode();
  }

  bool isValidOtp(String otp) {
    if (otp.isEmpty) {
      errorText = AppStrings.emptyOtpError;
      return false;
    }

    if (otp.length != 6) {
      errorText = AppStrings.invalidOtpError;
      return false;
    }

    return true;
  }

  Future<void> verifyOtp() async {
    String otp = otpController.text.trim();

    setState(() {
      errorText = null;
    });

    bool isValid = isValidOtp(
      otp,
    );

    if (!isValid) {
      setState(() {});
      return;
    }

    setState(() {
      isLoading = true;
    });

    bool result = await ServiceLocator.authPresenter.verifyOtp(
      otp,
    );

    setState(() {
      isLoading = false;
    });

    if (!mounted) {
      return;
    }

    if (result) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.biometric,
        (route) => false,
      );
    } else {
      setState(() {
        errorText = AppStrings.invalidOtpError;
      });
    }
  }

  Future<void> resendOtp() async {
    String phoneNumber = ServiceLocator.authPresenter.phoneNumber;

    if (phoneNumber.isEmpty) {
      return;
    }

    setState(() {
      isResending = true;
      errorText = null;
    });

    String otp = await ServiceLocator.authPresenter.sendOtp(
      phoneNumber,
    );

    setState(() {
      isResending = false;
    });

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'کد جدید برای تست: $otp',
        ),
      ),
    );
  }

  @override
  void dispose() {
    otpController.dispose();

    disableSecureMode();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String testOtp = ServiceLocator.authPresenter.getCurrentOtp();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          AppStrings.otpTitle,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(
            24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20,
              ),
              Center(
                child: Container(
                  width: 86,
                  height: 86,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(
                      26,
                    ),
                  ),
                  child: Icon(
                    Icons.sms_outlined,
                    size: 44,
                    color: AppColors.primary,
                  ),
                ),
              ),
              SizedBox(
                height: 34,
              ),
              Text(
                AppStrings.otpTitle,
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 8,
              ),
              Text(
                AppStrings.otpSubtitle,
                style: TextStyle(
                  color: AppColors.grey,
                  fontSize: 15,
                ),
              ),
              SizedBox(
                height: 28,
              ),
              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  letterSpacing: 8,
                  fontWeight: FontWeight.bold,
                ),
                decoration: InputDecoration(
                  hintText: AppStrings.otpHint,
                  counterText: '',
                  errorText: errorText,
                  prefixIcon: Icon(
                    Icons.password,
                    color: AppColors.primary,
                  ),
                ),
              ),
              SizedBox(
                height: 24,
              ),
              CustomButton(
                title: AppStrings.verifyOtp,
                onPressed: verifyOtp,
                isLoading: isLoading,
                icon: Icons.verified_user,
              ),
              SizedBox(
                height: 16,
              ),
              Center(
                child: TextButton(
                  onPressed: isResending ? null : resendOtp,
                  child: Text(
                    isResending ? 'در حال ارسال مجدد...' : 'ارسال مجدد کد',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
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
                    16,
                  ),
                  border: Border.all(
                    color: AppColors.warning.withOpacity(
                      0.35,
                    ),
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      'کد تست فعلی',
                      style: TextStyle(
                        color: AppColors.grey,
                        fontSize: 13,
                      ),
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    Text(
                      testOtp,
                      style: TextStyle(
                        color: AppColors.warning,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 4,
                      ),
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    Text(
                      'این کد فقط برای تست پروژه نمایش داده شده است.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.grey,
                        fontSize: 12,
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
