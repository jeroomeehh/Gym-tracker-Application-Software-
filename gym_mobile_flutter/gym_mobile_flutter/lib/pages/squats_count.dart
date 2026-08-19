import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/foundation.dart'; // for listEquals
import 'package:gym_mobile_app/ble_web_bridge.dart';

class SquatCountingPage extends StatefulWidget {
  const SquatCountingPage({Key? key}) : super(key: key);

  @override
  State<SquatCountingPage> createState() => _SquatCountingPageState();
}

class _SquatCountingPageState extends State<SquatCountingPage> {
  // Timer for elapsed time
  Timer? _timer;
  int _elapsedSeconds = 0;

  // BLE variables
  BluetoothDevice? _connectedDevice;
  List<BluetoothService> _services = [];
  String notificationValue = "N/A";
  // True counter: increments only when a new [1,0,0,0] is received.
  int _trueCounter = 0;
  bool _lastWasOne = false;

  // Target device details.
  final String targetDeviceId = "B5:28:A9:63:9A:0D";
  final String targetCharIdentifier = "fff1";

  // Subscription to simulated sensor values (web only), used so a browser-side
  // "simulate workout motion" button can drive this page without real BLE
  // hardware, the same way a real Arduino characteristic notification would.
  StreamSubscription<List<int>>? _simulatedSubscription;

  @override
  void initState() {
    super.initState();
    _startTimer();
    _checkPermissionsAndInit();
    _simulatedSubscription = simulatedBleValueStream().listen(
      _handleIncomingValue,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _simulatedSubscription?.cancel();
    // Disconnect from the BLE device when the page is disposed,
    // ensuring a fresh connection when the page is loaded again.
    _connectedDevice?.disconnect();
    super.dispose();
  }

  // Shared handler for a notification value, whether it came from a real BLE
  // characteristic or a simulated sensor reading.
  void _handleIncomingValue(List<int> value) {
    if (!mounted) return;
    if (listEquals(value, [1, 0, 0, 0])) {
      setState(() {
        // For the true counter, only increment if the previous value was not [1,0,0,0].
        if (!_lastWasOne) {
          _trueCounter++;
          _lastWasOne = true;
        }
      });
    } else if (listEquals(value, [0, 0, 0, 0])) {
      // Reset the flag so a subsequent [1,0,0,0] counts as new.
      setState(() {
        _lastWasOne = false;
      });
    }
    setState(() {
      notificationValue = value.toString();
    });
  }

  // Timer that updates every second.
  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _elapsedSeconds++;
      });
    });
  }

  // Format seconds into MM:SS format.
  String _formatTime(int totalSeconds) {
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    final minutesStr = minutes.toString().padLeft(2, '0');
    final secondsStr = seconds.toString().padLeft(2, '0');
    return '$minutesStr:$secondsStr';
  }

  // Check permissions and then initialize BLE scanning.
  void _checkPermissionsAndInit() async {
    var status = await Permission.location.status;
    if (status.isDenied) {
      final newStatus = await Permission.location.request();
      if (newStatus.isGranted || newStatus.isLimited) {
        _initBluetooth();
      }
    } else if (status.isGranted || status.isLimited) {
      _initBluetooth();
    }
    if (await Permission.location.status.isPermanentlyDenied) {
      openAppSettings();
    }
  }

  // Start scanning for BLE devices.
  void _initBluetooth() async {
    var subscription = FlutterBluePlus.onScanResults.listen(
      (results) async {
        for (ScanResult result in results) {
          // Check if this is our target device.
          if (result.device.id.toString().toUpperCase() == targetDeviceId) {
            await FlutterBluePlus.stopScan();
            _connectToDevice(result.device);
            break;
          }
        }
      },
      onError: (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      },
    );

    FlutterBluePlus.cancelWhenScanComplete(subscription);

    await FlutterBluePlus.adapterState
        .where((val) => val == BluetoothAdapterState.on)
        .first;

    await FlutterBluePlus.startScan();
  }

  // Connect to the target device and set up notifications.
  void _connectToDevice(BluetoothDevice device) async {
    try {
      await device.connect();
    } catch (e) {
      // Ignore error if already connected.
    }
    setState(() {
      _connectedDevice = device;
    });
    _services = await device.discoverServices();
    for (BluetoothService service in _services) {
      for (BluetoothCharacteristic characteristic in service.characteristics) {
        // Look for the characteristic that contains the target substring.
        if (characteristic.uuid.toString().toLowerCase().contains(
          targetCharIdentifier,
        )) {
          await characteristic.setNotifyValue(true);
          characteristic.value.listen(_handleIncomingValue);
          break;
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top Row: Back arrow, user avatar, name, and location.
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(width: 8.0),
                  const CircleAvatar(
                    radius: 24,
                    backgroundImage: AssetImage(
                      'assets/images/user_avatar.png',
                    ),
                  ),
                  const SizedBox(width: 12.0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Vanus Cheng',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        'United Kingdom',
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Main Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Title: START SQUATS
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.0),
                      child: Text(
                        'START SQUATS',
                        style: TextStyle(
                          fontSize: 40,
                          fontFamily: "bayon",
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                    // Workout Image
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          'assets/images/squats.png',
                          height: 260,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
                    // Timer Label
                    const Text(
                      'Time Elapsed',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Display the elapsed time.
                    Text(
                      _formatTime(_elapsedSeconds),
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Squat Count Label
                    const Text(
                      'Squat Count',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Circle displaying the true counter value.
                    Container(
                      width: 95,
                      height: 95,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.brown, width: 4),
                      ),
                      child: Center(
                        child: Text(
                          _trueCounter.toString(),
                          style: const TextStyle(
                            fontSize: 45,
                            fontWeight: FontWeight.bold,
                            color: Colors.brown,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Optionally display BLE connection status and last notification.
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          // pop  the page
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(
                            0xFFEFE3C4,
                          ), // Button color
                          foregroundColor: Colors.black, // Text color
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Stop Training",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.normal,
                            fontFamily: "impact",
                          ),
                        ),
                      ),
                    ),
                    if (_connectedDevice != null)
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Connected to ${_connectedDevice!.id}',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    Text(
                      'Last notification: $notificationValue',
                      style: const TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
