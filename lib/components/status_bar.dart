import 'package:flutter/material.dart';

class CustomStatusBar extends StatelessWidget {
  final String time;
  final int batteryLevel;
  final bool isAirplaneModeOn;
  final bool isWifiConnected;

  const CustomStatusBar({
    super.key,
    this.time = '13:39',
    this.batteryLevel = 79,
    this.isAirplaneModeOn = true,
    this.isWifiConnected = true,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Status bar',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Semantics(
              label: 'Current time $time',
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  time,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
              ),
            ),
            Semantics(
              label: _getNetworkStatusLabel(),
              child: Row(
                children: [
                  if (isAirplaneModeOn)
                    Icon(Icons.airplanemode_active,
                        size: 18, color: Colors.grey[700]),
                  if (isAirplaneModeOn) const SizedBox(width: 4),
                  if (isWifiConnected)
                    Icon(Icons.wifi, size: 18, color: Colors.grey[700]),
                  if (isWifiConnected) const SizedBox(width: 4),
                  Text('$batteryLevel', style: const TextStyle(fontSize: 14)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getNetworkStatusLabel() {
    List<String> status = [];
    if (isAirplaneModeOn) status.add('Airplane mode on');
    if (isWifiConnected) status.add('WiFi connected');
    status.add('Battery $batteryLevel percent');
    return 'Network status: ${status.join(', ')}';
  }
}