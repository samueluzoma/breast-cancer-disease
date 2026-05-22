import 'dart:convert';
import 'package:http/http.dart' as http;
import 'model.dart';

class PredictionService {
  // Verified Render URL
  // CORRECT VERSION
final String _baseUrl = "https://breast-cancer-detection-1-q7ko.onrender.com/predict";

  Future<PredictionResponse> getDiagnosis(List<double> features) async {
  try {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"features": features}),
    ).timeout(const Duration(seconds: 90)); // Increased timeout for Render wake-up

    if (response.statusCode == 200) {
      return PredictionResponse.fromJson(jsonDecode(response.body));
    } else {
      // This will now tell you the EXACT error from the Python side
      throw Exception("Server responded with code ${response.statusCode}: ${response.body}");
    }
  } on http.ClientException catch (e) {
    throw Exception("Network Error: Please check your data connection. $e");
  } catch (e) {
    // If it crashes here, 'e' will tell us why (e.g. FormatException)
    throw Exception("System Error: $e");
  }
}
}