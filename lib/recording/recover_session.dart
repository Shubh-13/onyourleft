import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../state/providers.dart';

/// Recovers an in-progress session once location is granted.
///
/// Launch stays usable with no grant. Recover failures are swallowed so a
/// plugin error cannot take down the home UI.
Future<void> recoverSessionIfPermitted(
  BuildContext context,
  WidgetRef ref,
) async {
  try {
    final session = ref.read(sessionControllerProvider.notifier);
    final recovered = await session.recoverIfPermitted();
    if (!context.mounted || recovered == null) {
      return;
    }
    if (session.takeRecoveredLiveOpen() &&
        GoRouterState.of(context).uri.path != '/record') {
      context.push('/record');
    }
  } catch (_) {
    // Home stays usable if recover or navigation fails.
  }
}
