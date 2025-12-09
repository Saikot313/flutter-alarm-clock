import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import "package:intl/intl.dart";

class Alarmhome extends StatefulWidget {
  const Alarmhome({super.key});

  @override
  State<Alarmhome> createState() => _AlarmhomeState();
}

class _AlarmhomeState extends State<Alarmhome> {
  Position? _position;
  final List<Map<String, dynamic>> _alarms = [];

  @override
  void initState() {
    super.initState();
    _fetchLocation();
  }

  Future<void> _fetchLocation() async {
    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) return;

    Position position = await Geolocator.getCurrentPosition();
    setState(() => _position = position);
  }

  Future<void> _pickTime() async {
    TimeOfDay? picked =
        await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (picked != null) {
      final now = DateTime.now();
      final alarmTime =
          DateTime(now.year, now.month, now.day, picked.hour, picked.minute)
              .add(const Duration(days: 1));
      setState(() {
        _alarms.add({
          'dateTime': alarmTime,
          'enabled': true,
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Alarm Clock"),
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Selected Location",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _position != null
                        ? "Lat: ${_position!.latitude}, Lng: ${_position!.longitude}"
                        : "Fetching location...",
                    style: const TextStyle(color: Colors.white),
                  ),
                )
              ],
            ),
            const SizedBox(height: 16),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[850],
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                ),
                onPressed: _pickTime,
                child: const Text("Add Alarm",
                    style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 24),
            const Text("Alarms",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: _alarms.length,
                itemBuilder: (context, index) {
                  final alarm = _alarms[index];
                  final time = DateFormat.jm().format(alarm['dateTime']);
                  final date =
                      DateFormat('EEE dd MMM yyyy').format(alarm['dateTime']);
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(time,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w500)),
                            const SizedBox(height: 4),
                            Text(date,
                                style: const TextStyle(color: Colors.white70)),
                          ],
                        ),
                        Switch(
                          value: alarm['enabled'],
                          activeColor: Colors.purpleAccent,
                          onChanged: (val) {
                            setState(() {
                              _alarms[index]['enabled'] = val;
                            });
                          },
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}