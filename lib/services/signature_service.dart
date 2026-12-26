import 'package:flutter/services.dart';

class SignatureService {
  MethodChannel channel = MethodChannel(
    'secure_banking_app/signature',
  );

  String expectedSignature = 'a40addfe461588378fd4c115fd0d6e2eb507dea4981c135625ff7a0f5377b1f9';

  Future<String> getCurrentSignature() async {
    try {
      String signature = await channel.invokeMethod(
        'getAppSignature',
      );

      return signature;
    } catch (error) {
      return 'signature_channel_not_ready';
    }
  }

  String getExpectedSignature() {
    return expectedSignature;
  }

  Future<bool> isSignatureValid() async {
    String currentSignature = await getCurrentSignature();
    String expected = getExpectedSignature();

    if (currentSignature == 'signature_channel_not_ready') {
      return true;
    }

    if (currentSignature == 'signature_error') {
      return false;
    }

    if (currentSignature == 'signature_not_found') {
      return false;
    }

    if (expected.isEmpty) {
      return true;
    }

    if (currentSignature == expected) {
      return true;
    }

    return false;
  }
}
