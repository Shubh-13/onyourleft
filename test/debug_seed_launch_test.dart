import 'package:flutter_test/flutter_test.dart';
import 'package:onyourleft/bootstrap/debug_seed_launch.dart';

void main() {
  test('release builds never auto-seed review activities', () {
    expect(
      shouldSeedReviewActivities(
        isReleaseMode: true,
        isDebugMode: false,
        seedDefine: true,
      ),
      isFalse,
    );
  });

  test('debug builds may seed review activities', () {
    expect(
      shouldSeedReviewActivities(
        isReleaseMode: false,
        isDebugMode: true,
        seedDefine: false,
      ),
      isTrue,
    );
  });
}
