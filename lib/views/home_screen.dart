import 'package:flutter/material.dart';

import '../services/service_locator.dart';
import '../utils/app_colors.dart';
import '../utils/app_routes.dart';
import '../utils/app_strings.dart';
import '../widgets/custom_button.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen> {
  String phoneNumber = '';
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    enableSecureMode();
    loadUserData();
  }

  Future<void> enableSecureMode() async {
    await ServiceLocator.screenshotService.enableSecureMode();
  }

  Future<void> disableSecureMode() async {
    await ServiceLocator.screenshotService.disableSecureMode();
  }

  Future<void> loadUserData() async {
    String? savedPhoneNumber =
        await ServiceLocator.authPresenter.getSavedPhoneNumber();

    setState(() {
      phoneNumber = savedPhoneNumber ?? 'کاربر بانک شریف';
      isLoading = false;
    });
  }

  void openSecurityReport() {
    Navigator.pushNamed(
      context,
      AppRoutes.securityReport,
    );
  }

  void openSettings() {
    Navigator.pushNamed(
      context,
      AppRoutes.settings,
    );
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
          AppStrings.homeTitle,
        ),
        actions: [
          IconButton(
            onPressed: openSettings,
            icon: Icon(
              Icons.settings,
            ),
          ),
        ],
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
                    Text(
                      'خوش آمدید',
                      style: TextStyle(
                        color: AppColors.grey,
                        fontSize: 15,
                      ),
                    ),
                    SizedBox(
                      height: 6,
                    ),
                    Text(
                      phoneNumber,
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      height: 24,
                    ),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(
                        22,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(
                          24,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.balanceTitle,
                            style: TextStyle(
                              color: AppColors.white.withOpacity(
                                0.85,
                              ),
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(
                            height: 12,
                          ),
                          Text(
                            '۱۲۵,۴۰۰,۰۰۰ ریال',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(
                            height: 28,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppStrings.cardNumber,
                                style: TextStyle(
                                  color: AppColors.white.withOpacity(
                                    0.75,
                                  ),
                                  fontSize: 13,
                                ),
                              ),
                              Icon(
                                Icons.credit_card,
                                color: AppColors.white,
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Directionality(
                              textDirection: TextDirection.ltr,
                              child: Text(
                                '۶۱۰۴ **** **** ۴۰۳۱',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 22,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _buildHomeAction(
                            title: 'انتقال وجه',
                            icon: Icons.send,
                            color: AppColors.primary,
                          ),
                        ),
                        SizedBox(
                          width: 12,
                        ),
                        Expanded(
                          child: _buildHomeAction(
                            title: 'پرداخت قبض',
                            icon: Icons.receipt_long,
                            color: AppColors.success,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 12,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _buildHomeAction(
                            title: 'خرید شارژ',
                            icon: Icons.phone_android,
                            color: AppColors.warning,
                          ),
                        ),
                        SizedBox(
                          width: 12,
                        ),
                        Expanded(
                          child: _buildHomeAction(
                            title: 'کارت‌ها',
                            icon: Icons.credit_card,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 24,
                    ),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(
                        18,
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
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: AppColors.success.withOpacity(
                                0.12,
                              ),
                              borderRadius: BorderRadius.circular(
                                15,
                              ),
                            ),
                            child: Icon(
                              Icons.arrow_downward,
                              color: AppColors.success,
                            ),
                          ),
                          SizedBox(
                            width: 14,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppStrings.lastTransaction,
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  'واریز حقوق - امروز',
                                  style: TextStyle(
                                    color: AppColors.grey,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '+۲۵,۰۰۰,۰۰۰',
                            style: TextStyle(
                              color: AppColors.success,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 24,
                    ),
                    CustomButton(
                      title: 'مشاهده گزارش امنیتی',
                      onPressed: openSecurityReport,
                      icon: Icons.security,
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildHomeAction({
    required String title,
    required IconData icon,
    required Color color,
  }) {
    return Container(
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
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: color.withOpacity(
                0.12,
              ),
              borderRadius: BorderRadius.circular(
                15,
              ),
            ),
            child: Icon(
              icon,
              color: color,
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            title,
            style: TextStyle(
              color: AppColors.black,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
