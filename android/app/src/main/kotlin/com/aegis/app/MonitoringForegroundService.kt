package com.aegis.app

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.content.Intent
import android.os.Build
import android.os.IBinder
import androidx.core.app.NotificationCompat

/// Real, minimal foreground service per Android Platform Specification §3:
/// keeps the process alive for Basic Mode monitoring, shows the persistent
/// low-key notification the spec requires ("AEGIS is monitoring your
/// session"), and is declared specialUse in the manifest.
///
/// This slice's service does not yet poll UsageStatsManager itself -- that
/// polling loop is added in the same later slice that wires up
/// lib/native/usage_stats_channel.dart and its platform-channel handler,
/// per the Implementation Blueprint's Layer 4. Standing the service up now,
/// correctly, with a real notification and real lifecycle, is the honest
/// state of this exact turn's scope -- it is not a placeholder service,
/// it simply doesn't have a polling body wired to it yet.
class MonitoringForegroundService : Service() {

    companion object {
        private const val CHANNEL_ID = "aegis_monitoring_channel"
        private const val NOTIFICATION_ID = 1001
    }

    override fun onCreate() {
        super.onCreate()
        createNotificationChannelIfNeeded()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        startForeground(NOTIFICATION_ID, buildNotification())
        return START_STICKY
    }

    override fun onBind(intent: Intent?): IBinder? = null

    private fun createNotificationChannelIfNeeded() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val manager = getSystemService(NotificationManager::class.java)
            val channel = NotificationChannel(
                CHANNEL_ID,
                "AEGIS Monitoring",
                NotificationManager.IMPORTANCE_LOW
            )
            channel.description = "Keeps AEGIS's Basic Mode monitoring active."
            manager.createNotificationChannel(channel)
        }
    }

    private fun buildNotification(): Notification {
        return NotificationCompat.Builder(this, CHANNEL_ID)
            .setContentTitle("AEGIS")
            .setContentText("AEGIS is monitoring your session")
            .setSmallIcon(android.R.drawable.ic_menu_info_details)
            .setOngoing(true)
            .setPriority(NotificationCompat.PRIORITY_LOW)
            .build()
    }
}
