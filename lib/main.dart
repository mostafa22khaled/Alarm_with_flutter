import 'package:flutter/material.dart';
import 'dart:async';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: AlarmScreen(), debugShowCheckedModeBanner: false);
  }
}

class AlarmScreen extends StatefulWidget {
  @override
  _AlarmScreenState createState() => _AlarmScreenState();
}

class _AlarmScreenState extends State<AlarmScreen> {
  TimeOfDay? alarmTime;
  Timer? timer;
  final player = AudioPlayer();
  String status = "No alarm set";

  void setAlarm() {
    if (alarmTime == null) return;

    timer?.cancel();

    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      final now = TimeOfDay.now();

      if (now.hour == alarmTime!.hour && now.minute == alarmTime!.minute) {
        player.play(AssetSource('alarm.mp3'));
      }
    });

    setState(() {
      status = "Alarm set at ${alarmTime!.format(context)}";
    });
  }

  void stopAlarm() {
    player.stop();
    timer?.cancel();
    setState(() {
      status = "Alarm stopped";
    });
  }

  Future<void> pickTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        alarmTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Alarm App')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(status),

            SizedBox(height: 20),

            ElevatedButton(onPressed: pickTime, child: Text("Pick Time")),

            ElevatedButton(onPressed: setAlarm, child: Text("Set Alarm")),

            ElevatedButton(onPressed: stopAlarm, child: Text("Stop Alarm")),
          ],
        ),
      ),
    );
  }
}
