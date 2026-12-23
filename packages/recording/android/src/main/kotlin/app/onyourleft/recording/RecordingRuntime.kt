package app.onyourleft.recording

import android.app.Activity
import android.content.Context
import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

internal object RecordingRuntime {
    lateinit var appContext: Context
    var activity: Activity? = null
    var service: RecordingService? = null
    var engine: RecordingEngine? = null

    private val mainHandler = Handler(Looper.getMainLooper())

    @Volatile
    var eventSink: EventChannel.EventSink? = null

    @Volatile
    var lastSnapshot: Map<String, Any?> = idleSnapshot()

    private var pendingStart: MethodChannel.Result? = null
    private var pendingRecover: MethodChannel.Result? = null

    fun emit(snapshot: Map<String, Any?>) {
        lastSnapshot = snapshot
        mainHandler.post {
            eventSink?.success(snapshot)
        }
    }

    fun requireVisibleActivity(): Activity {
        return activity ?: throw RecordingFault(
            "not_visible",
            "Recording must start from a visible screen.",
        )
    }

    fun awaitStart(result: MethodChannel.Result) {
        pendingStart = result
    }

    fun awaitRecover(result: MethodChannel.Result) {
        pendingRecover = result
    }

    fun completeStart(payload: Any?) {
        completePending(pendingStart, payload)
        pendingStart = null
    }

    fun completeRecover(payload: Any?) {
        completePending(pendingRecover, payload)
        pendingRecover = null
    }

    fun abortStart(result: MethodChannel.Result, error: Exception) {
        if (pendingStart === result) {
            completeStart(error)
        }
    }

    fun abortRecover(result: MethodChannel.Result, error: Exception) {
        if (pendingRecover === result) {
            completeRecover(error)
        }
    }

    private fun completePending(result: MethodChannel.Result?, payload: Any?) {
        if (result == null) {
            return
        }
        mainHandler.post {
            if (payload is Exception) {
                val fault = payload as? RecordingFault
                result.error(fault?.code ?: "storage", payload.message, null)
            } else {
                result.success(payload)
            }
        }
    }
}
