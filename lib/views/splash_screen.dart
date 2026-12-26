import 'package:flutter/material.dart';

import '../services/service_locator.dart';

class SplashScreen extends StatefulWidget {
  SplashScreen({super.key});

  @override
  State<SplashScreen> createState() {
    return _SplashScreenState();
  }
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    checkAppStatus();
  }

  Future<void> checkAppStatus() async {
    await Future.delayed(Duration(seconds: 2));

    String nextRoute = await ServiceLocator.splashPresenter.getNextRoute();

    if (mounted) {
      Navigator.pushReplacementNamed(context, nextRoute);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Color(0xfff5f7fb),
        body: SafeArea(
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/logo/sharif_bank_logo.png',
                      width: 260,
                    ),

                    SizedBox(height: 35),

                    CircularProgressIndicator(
                      color: Color(0xff174ea6),
                    ),

                    SizedBox(height: 16),

                    Text(
                      'در حال بررسی امنیت دستگاه...',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xff6b7280),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              Positioned(
                left: 0,
                right: 0,
                bottom: 25,
                child: Text(
                  'Secure Banking Demo',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xff9ca3af),
                    fontWeight: FontWeight.w500,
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