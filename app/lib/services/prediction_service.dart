import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/patient_data.dart';

const String kApiBaseUrl =
    'https://considerable-constraints-disposition-means.trycloudflare.com';

class PredictionService {
  static Future<bool> predict(PatientData data) async {
    final res = await http
        .post(
          Uri.parse('$kApiBaseUrl/predict'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(data.toJson()),
        )
        .timeout(const Duration(seconds: 30));
    if (res.statusCode != 200) {
      throw Exception('Server error ${res.statusCode}');
    }
    final body = jsonDecode(res.body) as Map<String, dynamic>;
    return body['prediction'] == 1;
  }
}
