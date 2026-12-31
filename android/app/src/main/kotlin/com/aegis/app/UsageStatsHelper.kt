package com.aegis.app

import android.app.AppOpsManager
import android.app.usage.UsageEvents
import android.app.usage.UsageStatsManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Process
import android.provider.Settings

/// Real native logic for Basic Mode monitoring -- Android Platform
/// Specification §1. Queries UsageStatsManager.queryEvents() and extracts
/// MOVE_TO_FOREGROUND/MOVE_TO_BACKGROUND transitions, which is exactly the
/// mechanism the spec describes. No business classification happens here;
/// this class returns raw events only, letting the Dart-side
/// AppSessionSyncService own Classification/Normalization per the Clean
/// Architecture Specification's layering.
class UsageStatsHelper(private val context: Context) {

    fun hasUsageAccess(): Boolean {
        val appOps = context.getSystemService(Context.APP_OPS_SERVICE) as AppOpsManager
        val mode = appOps.unsafeCheckOpNoThrow(
            AppOpsManager.OPSTR_GET_USAGE_STATS,
            Process.myUid(),
            context.packageName
        )
        return mode == AppOpsManager.MODE_ALLOWED
    }

    fun openUsageAccessSettings() {
        val intent = Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS)
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        intent.data = Uri.parse("package:${context.packageName}")
        context.startActivity(intent)
    }

    /// Returns a list of maps shaped {packageName, appName, timestamp,
    /// eventType} -- matching exactly what UsageStatsChannel (Dart side)
    /// expects to parse. appName falls back to packageName when the
    /// PackageManager lookup fails (e.g. an app that was uninstalled
    /// since the event was recorded), rather than throwing.
    fun queryEventsSince(sinceMillis: Long): List<Map<String, Any>> {
        val usageStatsManager =
            context.getSystemService(Context.USAGE_STATS_SERVICE) as UsageStatsManager
        val endMillis = System.currentTimeMillis()
        val usageEvents = usageStatsManager.queryEvents(sinceMillis, endMillis)

        val results = mutableListOf<Map<String, Any>>()
        val event = UsageEvents.Event()

        while (usageEvents.hasNextEvent()) {
            usageEvents.getNextEvent(event)

            val eventType = when (event.eventType) {
                UsageEvents.Event.MOVE_TO_FOREGROUND -> "foreground"
                UsageEvents.Event.MOVE_TO_BACKGROUND -> "background"
                else -> null
            } ?: continue

            results.add(
                mapOf(
                    "packageName" to event.packageName,
                    "appName" to resolveAppName(event.packageName),
                    "timestamp" to event.timeStamp,
                    "eventType" to eventType
                )
            )
        }

        return results
    }

    private fun resolveAppName(packageName: String): String {
        return try {
            val packageManager = context.packageManager
            val appInfo = packageManager.getApplicationInfo(packageName, 0)
            packageManager.getApplicationLabel(appInfo).toString()
        } catch (e: Exception) {
            packageName
        }
    }
}
