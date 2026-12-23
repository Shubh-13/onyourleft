import 'package:data/data.dart';
import 'package:flutter/foundation.dart';

const bool onyleftSeedDefine = bool.fromEnvironment('ONYLEFT_SEED');

const reviewSeedActivityIds = <String>[
  'seed-completed-run',
  'seed-evening-run',
  'seed-weekend-run',
];

/// Sample activities are opt-in. Installable debug APKs must start empty.
bool shouldSeedReviewActivities({
  required bool isReleaseMode,
  required bool isDebugMode,
  required bool seedDefine,
}) {
  if (isReleaseMode) {
    return false;
  }
  return seedDefine && isDebugMode;
}

Future<void> removeReviewSeedActivities(ActivityDatabase db) async {
  final activities = ActivityRepository(db);
  for (final id in reviewSeedActivityIds) {
    if (await activities.getById(id) != null) {
      await activities.deleteActivity(id);
    }
  }
}

Future<void> seedReviewActivitiesIfNeeded(ActivityDatabase db) async {
  if (!shouldSeedReviewActivities(
    isReleaseMode: kReleaseMode,
    isDebugMode: kDebugMode,
    seedDefine: onyleftSeedDefine,
  )) {
    await removeReviewSeedActivities(db);
    return;
  }

  final activities = ActivityRepository(db);
  final existing = await activities.getById('seed-completed-run');
  if (existing != null) {
    return;
  }

  final now = DateTime.now();
  final seed = DebugSeed(db);
  await seed.insertCompletedRun(
    id: 'seed-completed-run',
    startedAtEpochMs:
        now.subtract(const Duration(hours: 2)).millisecondsSinceEpoch,
    startedTimeZoneId: now.timeZoneName,
  );
  await seed.insertCompletedRun(
    id: 'seed-evening-run',
    startedAtEpochMs:
        now.subtract(const Duration(days: 1, hours: 4)).millisecondsSinceEpoch,
    startedTimeZoneId: now.timeZoneName,
    sampleCount: 60,
    includeHeartRate: false,
  );
  await seed.insertCompletedRun(
    id: 'seed-weekend-run',
    startedAtEpochMs:
        now.subtract(const Duration(days: 3, hours: 1)).millisecondsSinceEpoch,
    startedTimeZoneId: now.timeZoneName,
    sampleCount: 70,
    includeHeartRate: false,
    includePause: false,
  );
}
