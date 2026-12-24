package app.onyourleft.recording

import android.annotation.SuppressLint
import android.content.Context
import android.location.Location
import android.location.LocationListener
import android.location.LocationManager
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.HandlerThread
import android.os.SystemClock

/** Drop GPS callbacks older than this. Matches a short last-known age window. */
internal const val GPS_MAX_FIX_AGE_NANOS = 10_000_000_000L

/** GPS_PROVIDER only. Callbacks run on a dedicated HandlerThread. */
internal class GpsClient(
    context: Context,
    private val onFix: (GpsFix) -> Unit,
) {
    private val locationManager =
        context.getSystemService(Context.LOCATION_SERVICE) as LocationManager
    private var thread: HandlerThread? = null
    private var listening = false

    private val listener = object : LocationListener {
        override fun onLocationChanged(location: Location) {
            val ageNanos =
                SystemClock.elapsedRealtimeNanos() - location.elapsedRealtimeNanos
            if (ageNanos > GPS_MAX_FIX_AGE_NANOS) {
                return
            }
            onFix(location.toGpsFix())
        }

        @Deprecated("Deprecated in Java")
        override fun onStatusChanged(provider: String?, status: Int, extras: Bundle?) = Unit

        override fun onProviderEnabled(provider: String) = Unit

        override fun onProviderDisabled(provider: String) = Unit
    }

    @SuppressLint("MissingPermission")
    fun start() {
        if (listening) {
            return
        }
        val handlerThread = HandlerThread("oyl-gps").also { it.start() }
        thread = handlerThread
        val handler = Handler(handlerThread.looper)
        locationManager.requestLocationUpdates(
            LocationManager.GPS_PROVIDER,
            1000L,
            0f,
            listener,
            handler.looper,
        )
        listening = true
    }

    fun stop() {
        if (!listening) {
            thread?.quitSafely()
            thread = null
            return
        }
        locationManager.removeUpdates(listener)
        listening = false
        thread?.quitSafely()
        thread = null
    }
}

internal fun Location.toGpsFix(): GpsFix {
    val mock = if (Build.VERSION.SDK_INT >= 31) {
        isMock
    } else {
        @Suppress("DEPRECATION")
        isFromMockProvider
    }
    return GpsFix(
        timestampEpochMs = time,
        latitude = latitude,
        longitude = longitude,
        elapsedRealtimeNanos = elapsedRealtimeNanos,
        altitudeMeters = if (hasAltitude()) altitude else null,
        horizontalAccuracyMeters = if (hasAccuracy()) accuracy.toDouble() else null,
        verticalAccuracyMeters = if (Build.VERSION.SDK_INT >= 26 && hasVerticalAccuracy()) {
            verticalAccuracyMeters.toDouble()
        } else {
            null
        },
        speedMps = if (hasSpeed()) speed.toDouble() else null,
        bearingDeg = if (hasBearing()) bearing.toDouble() else null,
        isMock = mock,
    )
}
