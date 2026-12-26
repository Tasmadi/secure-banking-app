import 'package:flutter/material.dart';

import '../services/service_locator.dart';
import '../utils/app_colors.dart';
import '../utils/app_routes.dart';
import '../utils/app_strings.dart';
import '../widgets/custom_button.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({
    super.key,
  });

  @override
  State<LoginScreen> createState() {
    return _LoginScreenState();
  }
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController phoneController = TextEditingController();

  bool isLoading = false;
  String? errorText;

  bool isValidPhoneNumber(String phoneNumber) {
    if (phoneNumber.isEmpty) {
      errorText = AppStrings.emptyPhoneError;
      return false;
    }

    if (phoneNumber.length != 11) {
      errorText = AppStrings.invalidPhoneError;
      return false;
    }

    if (!phoneNumber.startsWith('09')) {
      errorText = AppStrings.invalidPhoneError;
      return false;
    }

    return true;
  }

  Future<void> sendOtp() async {
    String phoneNumber = phoneController.text.trim();

    setState(() {
      errorText = null;
    });

    bool isValid = isValidPhoneNumber(
      phoneNumber,
    );

    if (!isValid) {
      setState(() {});
      return;
    }

    setState(() {
      isLoading = true;
    });

    String otp = await ServiceLocator.authPresenter.sendOtp(
      phoneNumber,
    );

    setState(() {
      isLoading = false;
    });

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'کد تایید برای تست: $otp',
        ),
      ),
    );

    Navigator.pushNamed(
      context,
      AppRoutes.otp,
    );
  }

  @override
  void dispose() {
    phoneController.dispose();

    super.dispose();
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 35,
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
                    Icons.lock,
                    size: 44,
                    color: AppColors.primary,
                  ),
                ),
              ),
              SizedBox(
                height: 34,
              ),
              Text(
                AppStrings.loginTitle,
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 8,
              ),
              Text(
                AppStrings.loginSubtitle,
                style: TextStyle(
                  color: AppColors.grey,
                  fontSize: 15,
                ),
              ),
              SizedBox(
                height: 28,
              ),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                maxLength: 11,
                decoration: InputDecoration(
                  hintText: AppStrings.phoneHint,
                  counterText: '',
                  errorText: errorText,
                  prefixIcon: Icon(
                    Icons.phone_android,
                    color: AppColors.primary,
                  ),
                ),
              ),
              SizedBox(
                height: 24,
              ),
              CustomButton(
                title: AppStrings.sendOtp,
                onPressed: sendOtp,
                isLoading: isLoading,
                icon: Icons.sms,
              ),
              Spacer(),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(
                  16,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(
                    16,
                  ),
                ),
                child: Text(
                  'ورود با رمز یک‌بارمصرف انجام می‌شود و اطلاعات ورود بعد از تایید در فضای امن ذخیره خواهد شد.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.primaryDark,
                    fontSize: 13,
                    height: 1.6,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
