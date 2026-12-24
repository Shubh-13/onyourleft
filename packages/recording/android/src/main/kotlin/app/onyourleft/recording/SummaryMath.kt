package app.onyourleft.recording

internal const val ELEVATION_NOISE_THRESHOLD_METERS = 3.0
internal const val ELEVATION_SMOOTH_WINDOW = 11
internal const val ELEVATION_AVERAGE_WINDOW = 15

internal data class ElevationSummary(
    val hasElevationData: Boolean,
    val gainMeters: Double?,
    val lossMeters: Double?,
)

internal data class HeartRateSummary(
    val hasData: Boolean,
    val avgBpm: Int?,
    val maxBpm: Int?,
)

internal fun computeElevationSummary(samples: List<StoredSample>): ElevationSummary {
    val altitudes = samples.mapNotNull { sample ->
        sample.altitudeMeters?.takeIf { it.isFinite() }
    }
    if (altitudes.isEmpty()) {
        return ElevationSummary(false, null, null)
    }
    val smoothed = smoothElevationSeries(altitudes)
    var reference: Double? = null
    var gain = 0.0
    var loss = 0.0
    for (altitude in smoothed) {
        val current = reference
        if (current == null) {
            reference = altitude
            continue
        }
        val delta = altitude - current
        if (delta >= ELEVATION_NOISE_THRESHOLD_METERS) {
            gain += delta
            reference = altitude
        } else if (delta <= -ELEVATION_NOISE_THRESHOLD_METERS) {
            loss += -delta
            reference = altitude
        }
    }
    return ElevationSummary(true, gain, loss)
}

internal fun smoothElevationSeries(altitudes: List<Double>): List<Double> {
    if (altitudes.isEmpty()) {
        return emptyList()
    }
    val median = medianFilter(altitudes, ELEVATION_SMOOTH_WINDOW)
    val averaged = movingAverage(
        movingAverage(median, ELEVATION_AVERAGE_WINDOW),
        ELEVATION_AVERAGE_WINDOW,
    )
    val smoothed = ArrayList<Double>(averaged.size)
    var plotted: Double? = null
    for (altitude in averaged) {
        if (!altitude.isFinite()) {
            continue
        }
        val current = plotted
        if (current == null) {
            plotted = altitude
            smoothed.add(altitude)
            continue
        }
        val next = if (kotlin.math.abs(altitude - current) >= ELEVATION_NOISE_THRESHOLD_METERS) {
            altitude
        } else {
            current
        }
        plotted = next
        smoothed.add(next)
    }
    return smoothed
}

private fun medianFilter(values: List<Double>, window: Int): List<Double> {
    if (values.size < 3 || window < 3) {
        return values.toList()
    }
    val radius = window / 2
    return values.indices.map { index ->
        val start = (index - radius).coerceAtLeast(0)
        val end = (index + radius + 1).coerceAtMost(values.size)
        median(values.subList(start, end))
    }
}

private fun movingAverage(values: List<Double>, window: Int): List<Double> {
    if (values.size < 3 || window < 3) {
        return values.toList()
    }
    val radius = window / 2
    return values.indices.map { index ->
        val start = (index - radius).coerceAtLeast(0)
        val end = (index + radius + 1).coerceAtMost(values.size)
        values.subList(start, end).average()
    }
}

private fun median(values: List<Double>): Double {
    val sorted = values.sorted()
    val mid = sorted.size / 2
    return if (sorted.size % 2 == 1) {
        sorted[mid]
    } else {
        (sorted[mid - 1] + sorted[mid]) / 2
    }
}

internal fun pausedDurationFromIntervals(
    pauses: List<PauseRow>,
    untilEpochMs: Long,
): Long {
    var total = 0L
    for (pause in pauses) {
        val end = pause.resumedAtEpochMs ?: untilEpochMs
        val duration = end - pause.pausedAtEpochMs
        if (duration > 0) {
            total += duration
        }
    }
    return total
}

internal fun averagePaceSecPerKm(movingDurationMs: Long, distanceMeters: Double): Double? {
    if (distanceMeters <= 0) {
        return null
    }
    return movingDurationMs / distanceMeters
}

internal fun heartRateSummary(bpms: List<Int>): HeartRateSummary {
    if (bpms.isEmpty()) {
        return HeartRateSummary(false, null, null)
    }
    var sum = 0
    var maxBpm = bpms.first()
    for (bpm in bpms) {
        sum += bpm
        if (bpm > maxBpm) {
            maxBpm = bpm
        }
    }
    return HeartRateSummary(
        hasData = true,
        avgBpm = Math.round(sum.toDouble() / bpms.size).toInt(),
        maxBpm = maxBpm,
    )
}

internal fun recomputeHeader(
    activity: ActivityHeader,
    samples: List<StoredSample>,
    pauses: List<PauseRow>,
    heartRates: List<Int>,
    nowEpochMs: Long,
    endedAtEpochMs: Long?,
): ActivityHeader {
    val endEpochMs = endedAtEpochMs
        ?: if (samples.isEmpty()) activity.startedAtEpochMs else samples.last().timestampEpochMs
    val elapsed = (endEpochMs - activity.startedAtEpochMs).coerceAtLeast(0)
    val paused = pausedDurationFromIntervals(pauses, endEpochMs)
    val moving = if (samples.isEmpty()) {
        (elapsed - paused).coerceAtLeast(0)
    } else {
        samples.last().movingElapsedMs
    }
    val distance = if (samples.isEmpty()) 0.0 else samples.last().cumulativeDistanceMeters
    val elevation = computeElevationSummary(samples)
    val heart = heartRateSummary(heartRates)
    return activity.copy(
        status = if (endedAtEpochMs != null) SessionStatus.COMPLETED else activity.status,
        endedAtEpochMs = endedAtEpochMs ?: activity.endedAtEpochMs,
        elapsedDurationMs = elapsed,
        movingDurationMs = moving,
        pausedDurationMs = paused,
        distanceMeters = distance,
        avgPaceSecPerKm = averagePaceSecPerKm(moving, distance),
        elevationGainMeters = elevation.gainMeters,
        elevationLossMeters = elevation.lossMeters,
        avgHeartRateBpm = heart.avgBpm,
        maxHeartRateBpm = heart.maxBpm,
        hasElevationData = elevation.hasElevationData,
        hasHeartRateData = heart.hasData,
        sampleCount = samples.size,
        lastSampleSequence = if (samples.isEmpty()) -1 else samples.last().sequence,
        currentSegmentIndex = if (samples.isEmpty()) {
            activity.currentSegmentIndex
        } else {
            samples.last().segmentIndex
        },
        updatedAtEpochMs = nowEpochMs,
    )
}
