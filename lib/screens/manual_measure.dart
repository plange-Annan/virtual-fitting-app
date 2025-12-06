import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ManualMeasureScreen extends StatefulWidget {
  const ManualMeasureScreen({super.key});

  @override
  State<ManualMeasureScreen> createState() => _ManualMeasureScreenState();
}

class _ManualMeasureScreenState extends State<ManualMeasureScreen> {
  final bustController = TextEditingController();
  final waistController = TextEditingController();
  final hipsController = TextEditingController();

  String result = "";
  bool loading = false;

  Future<void> getRecommendation() async {
    setState(() => loading = true);

    final url = Uri.parse("http://localhost:8000/recommend-size");

    final body = json.encode({
      "bust": double.parse(bustController.text),
      "waist": double.parse(waistController.text),
      "hips": double.parse(hipsController.text),
    });

    try {
      final response = await http.post(url,
          headers: {"Content-Type": "application/json"}, body: body);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          result =
              "👕 Recommended Size: ${data['size']}\n📝 Comment: ${data['comment']}";
        });
      } else {
        setState(() => result = "No matching size found ❌");
      }
    } catch (e) {
      setState(() => result = "Connection failed — is the backend running?");
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manual Measurement"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            _input("Bust (cm)", bustController),
            _input("Waist (cm)", waistController),
            _input("Hips (cm)", hipsController),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: getRecommendation,
              child: const Text("Get Size Recommendation"),
            ),
            const SizedBox(height: 20),
            Text(result, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget _input(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}
