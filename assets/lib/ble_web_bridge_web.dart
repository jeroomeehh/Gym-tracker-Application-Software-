import 'dart:async';
import 'dart:convert';
import 'dart:html' as html;

/// Listens for `window.postMessage` calls from the surrounding page (e.g. the
/// Android phone simulator's "Simulate Workout Motion" button) and turns them
/// into the same `List<int>` shape a real Arduino BLE characteristic
/// notification would deliver, so the web build can be tested without real
/// hardware.
///
/// Expected message shape (sent as a JSON string):
///   { "type": "gym-ble-simulate", "value": [1, 0, 0, 0] }
Stream<List<int>> simulatedBleValueStream() {
  final controller = StreamController<List<int>>.broadcast();

  html.window.onMessage.listen((event) {
    final raw = event.data;
    if (raw is! String) return;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map && decoded['type'] == 'gym-ble-simulate') {
        final value = decoded['value'];
        if (value is List) {
          controller.add(value.map((e) => (e as num).toInt()).toList());
        }
      }
    } catch (_) {
      // Ignore malformed/unrelated messages.
    }
  });

  return controller.stream;
}
