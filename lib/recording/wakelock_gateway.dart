import 'package:wakelock_plus/wakelock_plus.dart';

abstract class WakelockGateway {
  Future<void> setEnabled(bool enabled);
}

class PluginWakelockGateway implements WakelockGateway {
  @override
  Future<void> setEnabled(bool enabled) {
    return enabled ? WakelockPlus.enable() : WakelockPlus.disable();
  }
}

class NoopWakelockGateway implements WakelockGateway {
  @override
  Future<void> setEnabled(bool enabled) async {}
}
