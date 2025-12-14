package com.example.crocobet

import android.content.Context
import android.hardware.fingerprint.FingerprintManager
import android.os.Build
import androidx.annotation.NonNull
import androidx.biometric.BiometricManager
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Extends FlutterFragmentActivity to host a custom MethodChannel ("com.crocobet.biometric")
 * that surfaces Android biometric hardware/enrollment/lockout status to Dart. The Dart side
 * checks this channel first for a quick, explicit signal and then falls back to local_auth
 * if the channel is unavailable,
 * avoids some cache cases
 */
class MainActivity : FlutterFragmentActivity() {
    private val CHANNEL = "com.crocobet.biometric"

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "hasFingerprintSupport" -> result.success(checkFingerprintSupport())
                "getBiometricStatus" -> result.success(getBiometricStatus())
                "isBiometricBlocked" -> result.success(isBiometricBlocked())
                else -> result.notImplemented()
            }
        }
    }

    private fun checkFingerprintSupport(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return false
        val fingerprintManager =
            getSystemService(Context.FINGERPRINT_SERVICE) as? FingerprintManager
        return fingerprintManager?.isHardwareDetected == true &&
                fingerprintManager.hasEnrolledFingerprints()
    }

    private fun getBiometricStatus(): String {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return "none"

        val biometricManager = BiometricManager.from(this)
        val authStatus =
            biometricManager.canAuthenticate(BiometricManager.Authenticators.BIOMETRIC_WEAK)

        val fingerprintManager =
            getSystemService(Context.FINGERPRINT_SERVICE) as? FingerprintManager
        val hasHardware = fingerprintManager?.isHardwareDetected ?: false
        val hasEnrolledFingerprints = fingerprintManager?.hasEnrolledFingerprints() ?: false

        if (authStatus == BiometricManager.BIOMETRIC_SUCCESS) {
            return if (hasHardware && hasEnrolledFingerprints) {
                "touch_id_available"
            } else {
                "none"
            }
        }

        return when (authStatus) {
            BiometricManager.BIOMETRIC_ERROR_NO_HARDWARE -> "none"
            BiometricManager.BIOMETRIC_ERROR_HW_UNAVAILABLE -> "none"
            BiometricManager.BIOMETRIC_ERROR_NONE_ENROLLED -> "none"
            7, 12, 13 -> "touch_id_available" // treat lockout as available, handled separately
            else -> "none"
        }
    }

    private fun isBiometricBlocked(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return false
        val biometricManager = BiometricManager.from(this)
        val authStatus =
            biometricManager.canAuthenticate(BiometricManager.Authenticators.BIOMETRIC_WEAK)

        return authStatus == 7 || authStatus == 12 || authStatus == 13
    }
}
