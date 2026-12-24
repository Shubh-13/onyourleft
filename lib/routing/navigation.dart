import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// Whether the current route can return to the screen that opened it.
bool canLeave(BuildContext context) {
  final router = GoRouter.maybeOf(context);
  if (router != null) {
    return router.canPop();
  }
  return Navigator.of(context).canPop();
}

/// Leaves the current overlay and returns to the screen that opened it.
///
/// Falls back to [fallback] when this route is the root of the stack, which
/// happens after a process restart or a replaced location.
void popOrGo(BuildContext context, {String fallback = '/'}) {
  final router = GoRouter.maybeOf(context);
  if (router != null) {
    if (router.canPop()) {
      router.pop();
      return;
    }
    router.go(fallback);
    return;
  }
  final navigator = Navigator.of(context);
  if (navigator.canPop()) {
    navigator.pop();
  }
}
