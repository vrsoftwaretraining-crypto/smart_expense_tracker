import 'package:flutter/material.dart';

class MedicineListScreen extends StatelessWidget {
  const MedicineListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Medicine List"),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          "Medicine List Screen",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}