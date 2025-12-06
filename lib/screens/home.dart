import 'manual_measure.dart';
import 'package:flutter/material.dart';
import 'package:virtual_fitting_app/screens/manual_measure.dart';
import 'scan.dart';




class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      appBar: AppBar(
        title: const Text("Virtual Fitting System"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            menuButton(context, "Manual Measurement", ManualMeasureScreen()),

            menuButton(context, "AI Body Scan (Beta)", const ScanScreen()),

            menuButton(context, "View Avatar (future)", null),
          ],
        ),
      ),
    );
  }

  Widget menuButton(BuildContext context, String text, Widget? page) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple,
          minimumSize: const Size(240, 55),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: page == null
            ? null
            : () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => page),
                ),
        child: Text(text, style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}
