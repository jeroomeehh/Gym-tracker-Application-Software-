// Non-web platforms (Android/iOS/desktop) have no browser "postMessage"
// channel, so the simulated Arduino sensor stream is simply empty here.
// The real implementation lives in ble_web_bridge_web.dart and is selected
// automatically by ble_web_bridge.dart when compiling for the web.
Stream<List<int>> simulatedBleValueStream() => const Stream<List<int>>.empty();
