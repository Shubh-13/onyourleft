package app.onyourleft.recording

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.os.Build

internal object RecordingNotifications {
    const val CHANNEL_ID = "oyl_recording"
    const val NOTIFICATION_ID = 41

    fun ensureChannel(context: Context) {
        if (Build.VERSION.SDK_INT < 26) {
            return
        }
        val manager = context.getSystemService(NotificationManager::class.java)
        val channel = NotificationChannel(
            CHANNEL_ID,
            context.getString(R.string.oyl_recording_channel),
            NotificationManager.IMPORTANCE_LOW,
        )
        channel.setShowBadge(false)
        channel.lockscreenVisibility = Notification.VISIBILITY_PRIVATE
        manager.createNotificationChannel(channel)
    }

    fun build(
        context: Context,
        type: ActivityKind?,
        status: SessionStatus,
        movingDurationMs: Long,
        distanceMeters: Double,
    ): Notification {
        ensureChannel(context)
        val publicVersion = baseBuilder(context)
            .setContentTitle(context.getString(R.string.oyl_recording_public))
            .setContentText(context.getString(R.string.oyl_recording_public))
            .build()

        val title = when (type) {
            ActivityKind.WALK -> "Walk"
            ActivityKind.RUN -> "Run"
            null -> context.getString(R.string.oyl_recording_public)
        }
        val body = "${formatDuration(movingDurationMs)} · ${formatDistance(distanceMeters)}"
        val builder = baseBuilder(context)
            .setContentTitle(title)
            .setContentText(body)
            .setPublicVersion(publicVersion)
            .setVisibility(Notification.VISIBILITY_PRIVATE)

        if (status == SessionStatus.RECORDING) {
            builder.addAction(action(context, RecordingService.ACTION_PAUSE, R.string.oyl_recording_pause, 1))
        } else if (status == SessionStatus.PAUSED) {
            builder.addAction(action(context, RecordingService.ACTION_RESUME, R.string.oyl_recording_resume, 2))
        }
        if (status.isActive || status == SessionStatus.FINALIZING) {
            builder.addAction(action(context, RecordingService.ACTION_STOP, R.string.oyl_recording_stop, 3))
        }
        return builder.build()
    }

    private fun baseBuilder(context: Context): Notification.Builder {
        val launch = context.packageManager.getLaunchIntentForPackage(context.packageName)
        val contentIntent = if (launch != null) {
            launch.addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP)
            PendingIntent.getActivity(
                context,
                0,
                launch,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )
        } else {
            null
        }
        val builder = if (Build.VERSION.SDK_INT >= 26) {
            Notification.Builder(context, CHANNEL_ID)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(context)
        }
        builder
            .setSmallIcon(R.drawable.ic_recording)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setCategory(Notification.CATEGORY_SERVICE)
            .setVisibility(Notification.VISIBILITY_PRIVATE)
        if (contentIntent != null) {
            builder.setContentIntent(contentIntent)
        }
        return builder
    }

    private fun action(
        context: Context,
        action: String,
        label: Int,
        requestCode: Int,
    ): Notification.Action {
        val intent = Intent(context, RecordingService::class.java)
            .setAction(action)
            .setPackage(context.packageName)
            .putExtra(RecordingService.EXTRA_FROM_NOTIFICATION, true)
        val pending = PendingIntent.getService(
            context,
            requestCode,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        return Notification.Action.Builder(null, context.getString(label), pending).build()
    }

    private fun formatDuration(movingDurationMs: Long): String {
        val totalSeconds = (movingDurationMs / 1000).coerceAtLeast(0)
        val hours = totalSeconds / 3600
        val minutes = (totalSeconds % 3600) / 60
        val seconds = totalSeconds % 60
        return if (hours > 0) {
            "%d:%02d:%02d".format(hours, minutes, seconds)
        } else {
            "%d:%02d".format(minutes, seconds)
        }
    }

    private fun formatDistance(distanceMeters: Double): String {
        return "%.2f km".format(distanceMeters / 1000.0)
    }
}
