package app.onyourleft.recording

import android.app.Service
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.IBinder

class RecordingService : Service() {
    override fun onBind(intent: Intent?): IBinder? = null

    override fun onCreate() {
        super.onCreate()
        RecordingRuntime.service = this
        if (RecordingRuntime.engine == null) {
            RecordingRuntime.engine = RecordingEngine(applicationContext)
        }
        RecordingNotifications.ensureChannel(this)
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (!startAsForegroundOrRefuse(intent)) {
            return START_NOT_STICKY
        }
        val engine = RecordingRuntime.engine
            ?: RecordingEngine(applicationContext).also { RecordingRuntime.engine = it }

        Thread {
            if (intent == null) {
                handleStickyRestart(engine)
                return@Thread
            }
            when (intent.action) {
                ACTION_START -> handleStart(engine, intent)
                ACTION_RECOVER -> handleRecover(engine)
                ACTION_PAUSE -> {
                    if (isTrustedCaller(intent)) {
                        runEngine(engine) { pause() }
                    }
                }
                ACTION_RESUME -> {
                    if (isTrustedCaller(intent)) {
                        runEngine(engine) { resume() }
                    }
                }
                ACTION_STOP -> {
                    if (isTrustedStop(intent)) {
                        runEngine(engine) {
                            if (isActive()) {
                                stop()
                            }
                        }
                        stopForegroundAndSelf()
                    }
                }
                ACTION_DISCARD -> {
                    if (isTrustedStop(intent)) {
                        runEngine(engine) {
                            discard()
                        }
                        stopForegroundAndSelf()
                    }
                }
                ACTION_SHUTDOWN -> {
                    if (isTrustedCaller(intent)) {
                        stopForegroundAndSelf()
                    }
                }
                else -> maybeStopIfIdle(engine)
            }
        }.start()
        return START_STICKY
    }

    override fun onDestroy() {
        if (RecordingRuntime.service === this) {
            RecordingRuntime.service = null
        }
        super.onDestroy()
    }

    fun refreshNotification() {
        val snapshot = RecordingRuntime.lastSnapshot
        val type = ActivityKind.fromStorage(snapshot["type"] as String?)
        val status = when (snapshot["status"] as String?) {
            "RECORDING" -> SessionStatus.RECORDING
            "PAUSED" -> SessionStatus.PAUSED
            "FINALIZING" -> SessionStatus.FINALIZING
            else -> SessionStatus.IDLE
        }
        val notification = RecordingNotifications.build(
            context = this,
            type = type,
            status = status,
            movingDurationMs = (snapshot["movingDurationMs"] as Number?)?.toLong() ?: 0L,
            distanceMeters = (snapshot["distanceMeters"] as Number?)?.toDouble() ?: 0.0,
        )
        val manager = getSystemService(NOTIFICATION_SERVICE) as android.app.NotificationManager
        manager.notify(RecordingNotifications.NOTIFICATION_ID, notification)
    }

    private fun handleStart(engine: RecordingEngine, intent: Intent) {
        if (!intent.getBooleanExtra(EXTRA_FROM_APP, false)) {
            return
        }
        val type = ActivityKind.fromStorage(intent.getStringExtra(EXTRA_TYPE))
        if (type == null) {
            RecordingRuntime.completeStart(
                RecordingFault("invalid_type", "Activity type must be RUN or WALK."),
            )
            stopForegroundAndSelf()
            return
        }
        try {
            val snapshot = engine.call { start(type) }
            RecordingRuntime.completeStart(snapshot)
        } catch (error: Exception) {
            RecordingRuntime.completeStart(error)
            stopForegroundAndSelf()
        }
    }

    private fun handleRecover(engine: RecordingEngine) {
        try {
            val snapshot = engine.call { recover() }
            RecordingRuntime.completeRecover(snapshot)
            if (snapshot == null) {
                stopForegroundAndSelf()
            } else {
                refreshNotification()
            }
        } catch (error: Exception) {
            RecordingRuntime.completeRecover(error)
            stopForegroundAndSelf()
        }
    }

    private fun handleStickyRestart(engine: RecordingEngine) {
        try {
            val snapshot = engine.call { recover() }
            if (snapshot == null) {
                stopForegroundAndSelf()
            } else {
                refreshNotification()
            }
        } catch (_: Exception) {
            stopForegroundAndSelf()
        }
    }

    private fun runEngine(engine: RecordingEngine, block: RecordingEngine.() -> Unit) {
        try {
            engine.call(block)
            refreshNotification()
        } catch (_: Exception) {
            // Notification actions ignore invalid-state races.
        }
    }

    private fun maybeStopIfIdle(engine: RecordingEngine) {
        val active = try {
            engine.call { isActive() }
        } catch (_: Exception) {
            false
        }
        if (!active) {
            stopForegroundAndSelf()
        }
    }

    private fun isTrustedStop(intent: Intent): Boolean = isTrustedCaller(intent)

    private fun isTrustedCaller(intent: Intent): Boolean {
        return intent.getBooleanExtra(EXTRA_FROM_NOTIFICATION, false) ||
            intent.getBooleanExtra(EXTRA_FROM_APP, false)
    }

    private fun startAsForegroundOrRefuse(intent: Intent?): Boolean {
        return try {
            RecordingPermissions.requireAnyLocation(this)
            startAsForeground()
            true
        } catch (error: Exception) {
            refuseForegroundStart(intent, error)
            false
        }
    }

    private fun refuseForegroundStart(intent: Intent?, error: Exception) {
        when (intent?.action) {
            ACTION_START -> RecordingRuntime.completeStart(error)
            ACTION_RECOVER -> RecordingRuntime.completeRecover(error)
        }
        stopSelf()
    }

    private fun startAsForeground() {
        val notification = RecordingNotifications.build(
            context = this,
            type = null,
            status = SessionStatus.IDLE,
            movingDurationMs = 0,
            distanceMeters = 0.0,
        )
        if (Build.VERSION.SDK_INT >= 29) {
            startForeground(
                RecordingNotifications.NOTIFICATION_ID,
                notification,
                ServiceInfo.FOREGROUND_SERVICE_TYPE_LOCATION,
            )
        } else {
            startForeground(RecordingNotifications.NOTIFICATION_ID, notification)
        }
    }

    private fun stopForegroundAndSelf() {
        stopForeground(STOP_FOREGROUND_REMOVE)
        stopSelf()
    }

    companion object {
        const val ACTION_START = "app.onyourleft.recording.START"
        const val ACTION_RECOVER = "app.onyourleft.recording.RECOVER"
        const val ACTION_PAUSE = "app.onyourleft.recording.PAUSE"
        const val ACTION_RESUME = "app.onyourleft.recording.RESUME"
        const val ACTION_STOP = "app.onyourleft.recording.STOP"
        const val ACTION_DISCARD = "app.onyourleft.recording.DISCARD"
        const val ACTION_SHUTDOWN = "app.onyourleft.recording.SHUTDOWN"
        const val EXTRA_TYPE = "type"
        const val EXTRA_FROM_APP = "fromApp"
        const val EXTRA_FROM_NOTIFICATION = "fromNotification"
    }
}
