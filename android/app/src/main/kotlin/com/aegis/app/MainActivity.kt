package com.aegis.app

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/// The single native entry point. Registers the two real platform channels
/// this MVP slice uses -- UsageStatsChannel and battery-optimization --
/// against their Kotlin-side helpers. AccessibilityChannel/HardLockChannel
/// are Advanced Mode (sideload flavor) concerns not yet built in this
/// slice, per the Implementation Blueprint's Layer 13 sequencing.
class MainActivity : FlutterActivity() {

    private val usageStatsChannelName = "com.aegis.app/usage_stats"
    private val batteryChannelName = "com.aegis.app/battery_optimization"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        val usageStatsHelper = UsageStatsHelper(applicationContext)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, usageStatsChannelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "hasUsageAccess" -> result.success(usageStatsHelper.hasUsageAccess())
                    "openUsageAccessSettings" -> {
                        usageStatsHelper.openUsageAccessSettings()
                        result.success(null)
                    }
                    "queryEventsSince" -> {
                        val sinceMillis = call.argument<Long>("sinceMillis")
                        if (sinceMillis == null) {
                            result.error("INVALID_ARGUMENT", "sinceMillis is required", null)
                        } else {
                            result.success(usageStatsHelper.queryEventsSince(sinceMillis))
                        }
                    }
                    else -> result.notImplemented()
                }
            }

        val batteryHelper = BatteryOptimizationHelper(applicationContext)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, batteryChannelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "isIgnoringBatteryOptimizations" ->
                        result.success(batteryHelper.isIgnoringBatteryOptimizations())
                    "requestIgnoreBatteryOptimizations" -> {
                        batteryHelper.requestIgnoreBatteryOptimizations()
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }
}
