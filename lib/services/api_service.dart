import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // ❗ بدون / في الآخر
  static const String baseUrl =
      "https://phishing-1-jk51.onrender.com/";

  static Future<String> getPrediction(String text) async {
    final url = Uri.parse("$baseUrl/predict");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "text": text, // ✅ نفس اللي السيرفر مستنيه
      }),
    );

    // ✅ check لو السيرفر رد صح
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return data["result"] == "safe"
          ? "This link is safe ✅"
          : "Danger! Phishing detected ❌";
    } else {
      throw Exception("Failed to connect to server");
    }
  }
}