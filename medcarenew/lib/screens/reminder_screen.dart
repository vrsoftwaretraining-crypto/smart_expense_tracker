import 'package:flutter/material.dart';

class ReminderScreen extends StatelessWidget {
  const ReminderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Today's Reminder"),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          "Today's Reminder Screen",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}