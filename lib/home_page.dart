import 'package:flutter/material.dart';
import 'services/api_service.dart';
import 'widgets/custom_app_bar.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller = TextEditingController();

  String result = "";
  bool isLoading = false;

  void predict() async {
    if (controller.text.trim().isEmpty) {
      setState(() {
        result = "Please enter text";
      });
      return;
    }

    setState(() {
      isLoading = true;
      result = "";
    });

    try {
      String response =
          await ApiService.getPrediction(controller.text.trim());

      setState(() {
        result = response;
      });
    } catch (e) {
      setState(() {
        result = "Error: $e";
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "AI Prediction",
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Enter message",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: isLoading ? null : predict,
              child: isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text("Predict"),
            ),
            const SizedBox(height: 20),
            Text(
              result.isEmpty ? "Result will appear here" : result,
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}