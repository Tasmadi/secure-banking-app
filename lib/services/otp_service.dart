import 'dart:math';

class OtpService {
  String currentOtp = '';
  DateTime? otpExpireTime;

  Future<String> sendOtp(String phoneNumber) async {
    await Future.delayed(
      Duration(milliseconds: 700),
    );

    currentOtp = generateOtp();

    otpExpireTime = DateTime.now().add(
      Duration(minutes: 2),
    );

    return currentOtp;
  }

  String generateOtp() {
    Random random = Random.secure();

    int number = 100000 + random.nextInt(900000);

    return number.toString();
  }

  Future<bool> verifyOtp(String otp) async {
    await Future.delayed(
      Duration(milliseconds: 500),
    );

    if (currentOtp.isEmpty) {
      return false;
    }

    if (otpExpireTime == null) {
      return false;
    }

    if (DateTime.now().isAfter(otpExpireTime!)) {
      return false;
    }

    if (otp == currentOtp) {
      clearOtp();
      return true;
    }

    return false;
  }

  String getCurrentOtp() {
    return currentOtp;
  }

  bool isOtpExpired() {
    if (otpExpireTime == null) {
      return true;
    }

    if (DateTime.now().isAfter(otpExpireTime!)) {
      return true;
    }

    return false;
  }

  void clearOtp() {
    currentOtp = '';
    otpExpireTime = null;
  }
}
