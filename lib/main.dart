import 'package:flutter/material.dart';

import 'utils/app_colors.dart';
import 'utils/app_routes.dart';
import 'utils/app_strings.dart';

import 'views/splash_screen.dart';
import 'views/login_screen.dart';
import 'views/otp_screen.dart';
import 'views/biometric_screen.dart';
import 'views/home_screen.dart';
import 'views/security_report_screen.dart';
import 'views/settings_screen.dart';

void main() {
  runApp(
    SecureBankingApp(),
  );
}

class SecureBankingApp extends StatelessWidget {
  SecureBankingApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primary,
        fontFamily: 'Ray',
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          centerTitle: true,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.inputBackground,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              14,
            ),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              14,
            ),
            borderSide: BorderSide(
              color: AppColors.primary,
              width: 1.4,
            ),
          ),
        ),
      ),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? SizedBox(),
        );
      },
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (context) => SplashScreen(),
        AppRoutes.login: (context) => LoginScreen(),
        AppRoutes.otp: (context) => OtpScreen(),
        AppRoutes.biometric: (context) => BiometricScreen(),
        AppRoutes.home: (context) => HomeScreen(),
        AppRoutes.securityReport: (context) => SecurityReportScreen(),
        AppRoutes.settings: (context) => SettingsScreen(),
      },
    );
  }
}
