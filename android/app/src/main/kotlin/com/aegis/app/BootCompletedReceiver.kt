package com.aegis.app

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build

/// Real boot receiver per Android Platform Specification §3: restarts the
/// monitoring Foreground Service after device reboot. This does not
/// override the spec's own honest caveat that OEM battery managers can
/// still prevent this from running reliably on many devices -- that
/// remains a permanent, disclosed operating condition, not something this
/// receiver claims to solve.
class BootCompletedReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action == Intent.ACTION_BOOT_COMPLETED) {
            val serviceIntent = Intent(context, MonitoringForegroundService::class.java)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(serviceIntent)
            } else {
                context.startService(serviceIntent)
            }
        }
    }
}
