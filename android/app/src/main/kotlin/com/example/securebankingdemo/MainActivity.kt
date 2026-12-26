package com.example.securebankingdemo

import android.content.pm.PackageManager
import android.os.Build
import android.view.WindowManager
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.security.MessageDigest

class MainActivity : FlutterFragmentActivity() {
    private val screenshotChannelName = "secure_banking_app/screenshot"
    private val signatureChannelName = "secure_banking_app/signature"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            screenshotChannelName
        ).setMethodCallHandler { call, result ->
            if (call.method == "enableSecureMode") {
                enableSecureMode()
                result.success(true)
            } else if (call.method == "disableSecureMode") {
                disableSecureMode()
                result.success(true)
            } else {
                result.notImplemented()
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            signatureChannelName
        ).setMethodCallHandler { call, result ->
            if (call.method == "getAppSignature") {
                val signature = getAppSignature()
                result.success(signature)
            } else {
                result.notImplemented()
            }
        }
    }

    private fun enableSecureMode() {
        window.setFlags(
            WindowManager.LayoutParams.FLAG_SECURE,
            WindowManager.LayoutParams.FLAG_SECURE
        )
    }

    private fun disableSecureMode() {
        window.clearFlags(
            WindowManager.LayoutParams.FLAG_SECURE
        )
    }

    private fun getAppSignature(): String {
        return try {
            val packageInfo = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                packageManager.getPackageInfo(
                    packageName,
                    PackageManager.GET_SIGNING_CERTIFICATES
                )
            } else {
                packageManager.getPackageInfo(
                    packageName,
                    PackageManager.GET_SIGNATURES
                )
            }

            val signatures = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                packageInfo.signingInfo?.apkContentsSigners
            } else {
                @Suppress("DEPRECATION")
                packageInfo.signatures
            }

            if (signatures == null || signatures.isEmpty()) {
                return "signature_not_found"
            }

            val signatureBytes = signatures[0].toByteArray()
            val messageDigest = MessageDigest.getInstance("SHA-256")
            val digest = messageDigest.digest(signatureBytes)

            digest.joinToString("") { byte ->
                "%02x".format(byte)
            }
        } catch (error: Exception) {
            "signature_error"
        }
    }
}