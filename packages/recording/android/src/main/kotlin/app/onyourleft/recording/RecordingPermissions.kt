package app.onyourleft.recording

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build

internal object RecordingPermissions {
    fun hasFineLocation(context: Context): Boolean {
        return context.checkSelfPermission(Manifest.permission.ACCESS_FINE_LOCATION) ==
            PackageManager.PERMISSION_GRANTED
    }

    fun hasCoarseLocation(context: Context): Boolean {
        return context.checkSelfPermission(Manifest.permission.ACCESS_COARSE_LOCATION) ==
            PackageManager.PERMISSION_GRANTED
    }

    fun hasAnyLocation(context: Context): Boolean {
        return hasFineLocation(context) || hasCoarseLocation(context)
    }

    fun hasCoarseOnly(context: Context): Boolean {
        return hasCoarseLocation(context) && !hasFineLocation(context)
    }

    fun requireAnyLocation(context: Context) {
        if (hasAnyLocation(context)) {
            return
        }
        throw RecordingFault(
            "permission_denied",
            "Location permission is required to start the recording service.",
        )
    }

    fun requireFineLocation(context: Context) {
        if (hasFineLocation(context)) {
            return
        }
        if (hasCoarseOnly(context)) {
            throw RecordingFault(
                "coarse_only",
                "Approximate location cannot be used for recording.",
            )
        }
        throw RecordingFault(
            "permission_denied",
            "Fine location permission is required to record.",
        )
    }

    fun hasNotificationPermission(context: Context): Boolean {
        if (Build.VERSION.SDK_INT < 33) {
            return true
        }
        return context.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) ==
            PackageManager.PERMISSION_GRANTED
    }
}
