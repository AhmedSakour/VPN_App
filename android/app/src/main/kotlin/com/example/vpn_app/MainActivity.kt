package com.example.vpn_app

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import android.net.TrafficStats
import android.os.Process

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.example.vpn_app/vpn"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "getTrafficStats") {
                try {
                    val uid = Process.myUid()
                    val rxBytes = TrafficStats.getUidRxBytes(uid)
                    val txBytes = TrafficStats.getUidTxBytes(uid)

                    if (rxBytes == TrafficStats.UNSUPPORTED.toLong() || txBytes == TrafficStats.UNSUPPORTED.toLong()) {
                        result.error("UNAVAILABLE", "TrafficStats unsupported on this device", null)
                    } else {
                        result.success(mapOf("rxBytes" to rxBytes, "txBytes" to txBytes))
                    }
                } catch (e: Exception) {
                    result.error("UNAVAILABLE", "Could not fetch TrafficStats: ${e.message}", null)
                }
            } else {
                result.notImplemented()
            }
        }
    }
}
