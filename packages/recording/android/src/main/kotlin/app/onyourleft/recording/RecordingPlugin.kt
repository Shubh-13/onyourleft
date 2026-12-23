package app.onyourleft.recording

import android.content.Context
import android.content.Intent
import android.os.Handler
import android.os.Looper
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class RecordingPlugin :
    FlutterPlugin,
    MethodChannel.MethodCallHandler,
    EventChannel.StreamHandler,
    ActivityAware {

    private lateinit var appContext: Context
    private var methods: MethodChannel? = null
    private var events: EventChannel? = null
    private val mainHandler = Handler(Looper.getMainLooper())

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        appContext = binding.applicationContext
        RecordingRuntime.appContext = appContext
        methods = MethodChannel(binding.binaryMessenger, METHOD_CHANNEL).also {
            it.setMethodCallHandler(this)
        }
        events = EventChannel(binding.binaryMessenger, EVENT_CHANNEL).also {
            it.setStreamHandler(this)
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        methods?.setMethodCallHandler(null)
        events?.setStreamHandler(null)
        methods = null
        events = null
        RecordingRuntime.eventSink = null
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        RecordingRuntime.activity = binding.activity
    }

    override fun onDetachedFromActivityForConfigChanges() {
        RecordingRuntime.activity = null
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        RecordingRuntime.activity = binding.activity
    }

    override fun onDetachedFromActivity() {
        RecordingRuntime.activity = null
    }

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        RecordingRuntime.eventSink = events
        events?.success(RecordingRuntime.lastSnapshot)
    }

    override fun onCancel(arguments: Any?) {
        RecordingRuntime.eventSink = null
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "hasFineLocationPermission" -> {
                result.success(RecordingPermissions.hasFineLocation(appContext))
            }
            "start" -> start(call, result)
            "pause" -> runCommand(result) { engine().call { pause() } }
            "resume" -> resume(result)
            "stop" -> stop(result)
            "discard" -> discard(result)
            "recover" -> recover(result)
            "currentSnapshot" -> runCommand(result) {
                engineOrNull()?.call { currentSnapshot() } ?: idleSnapshot()
            }
            else -> result.notImplemented()
        }
    }

    private fun start(call: MethodCall, result: MethodChannel.Result) {
        var handedOff = false
        try {
            val activity = RecordingRuntime.requireVisibleActivity()
            RecordingPermissions.requireAnyLocation(appContext)
            RecordingPermissions.requireFineLocation(appContext)
            val type = ActivityKind.fromStorage(call.argument<String>("type"))
                ?: throw RecordingFault("invalid_type", "Activity type must be RUN or WALK.")
            val intent = Intent(activity, RecordingService::class.java)
                .setAction(RecordingService.ACTION_START)
                .putExtra(RecordingService.EXTRA_TYPE, type.storage)
                .putExtra(RecordingService.EXTRA_FROM_APP, true)
            RecordingRuntime.awaitStart(result)
            handedOff = true
            activity.startForegroundService(intent)
        } catch (error: Exception) {
            if (handedOff) {
                RecordingRuntime.abortStart(result, error)
            } else {
                fail(result, error)
            }
        }
    }

    private fun resume(result: MethodChannel.Result) {
        try {
            RecordingRuntime.requireVisibleActivity()
            RecordingPermissions.requireFineLocation(appContext)
            if (RecordingRuntime.service == null) {
                throw RecordingFault(
                    "invalid_state",
                    "Resume requires the recording service to be running.",
                )
            }
            runCommand(result) { engine().call { resume() } }
        } catch (error: Exception) {
            fail(result, error)
        }
    }

    private fun stop(result: MethodChannel.Result) {
        runCommand(result) {
            val id = engine().call { stop() }
            sendService(RecordingService.ACTION_SHUTDOWN)
            id
        }
    }

    private fun discard(result: MethodChannel.Result) {
        runCommand(result) {
            engine().call { discard() }
            sendService(RecordingService.ACTION_SHUTDOWN)
            null
        }
    }

    private fun recover(result: MethodChannel.Result) {
        var handedOff = false
        try {
            val activity = RecordingRuntime.requireVisibleActivity()
            RecordingPermissions.requireAnyLocation(appContext)
            val intent = Intent(activity, RecordingService::class.java)
                .setAction(RecordingService.ACTION_RECOVER)
                .putExtra(RecordingService.EXTRA_FROM_APP, true)
            RecordingRuntime.awaitRecover(result)
            handedOff = true
            activity.startForegroundService(intent)
        } catch (error: Exception) {
            if (handedOff) {
                RecordingRuntime.abortRecover(result, error)
            } else {
                fail(result, error)
            }
        }
    }

    private fun sendService(action: String) {
        val context: Context = RecordingRuntime.activity ?: appContext
        val intent = Intent(context, RecordingService::class.java)
            .setAction(action)
            .putExtra(RecordingService.EXTRA_FROM_APP, true)
        context.startService(intent)
    }

    private fun engine(): RecordingEngine {
        return engineOrNull() ?: RecordingEngine(appContext).also {
            RecordingRuntime.engine = it
        }
    }

    private fun engineOrNull(): RecordingEngine? = RecordingRuntime.engine

    private fun runCommand(result: MethodChannel.Result, block: () -> Any?) {
        Thread {
            try {
                val value = block()
                mainHandler.post { result.success(value) }
            } catch (error: Exception) {
                mainHandler.post { fail(result, error) }
            }
        }.start()
    }

    private fun fail(result: MethodChannel.Result, error: Exception) {
        val fault = error as? RecordingFault
        val code = fault?.code ?: "storage"
        result.error(code, error.message, null)
    }

    companion object {
        const val METHOD_CHANNEL = "app.onyourleft.recording/methods"
        const val EVENT_CHANNEL = "app.onyourleft.recording/events"
    }
}
