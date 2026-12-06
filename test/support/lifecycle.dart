import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Leaves the app and comes back through every state between, as the system
/// does; AppLifecycleListener asserts the order.
void leaveAndResume(WidgetTester tester) {
  for (final state in const [
    AppLifecycleState.inactive,
    AppLifecycleState.hidden,
    AppLifecycleState.paused,
    AppLifecycleState.hidden,
    AppLifecycleState.inactive,
    AppLifecycleState.resumed,
  ]) {
    tester.binding.handleAppLifecycleStateChanged(state);
  }
}
