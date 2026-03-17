import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/solution.dart';

class ApiService {
  // Use 10.0.2.2 for Android Emulator to connect to PC's localhost
  // Use your PC's local IP (e.g., 192.168.x.x) for physical devices
  static const String _baseUrl = 'http://10.0.2.2:8000';

  Future<MathSolution> solveProblem(String expression, String type) async {
    final url = Uri.parse('$_baseUrl/solve');
    
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'type': type,
          'expression': expression,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return MathSolution.fromJson(data);
      } else {
        throw Exception('Failed to connect to Python API: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error connecting to API: $e');
    }
  }
}
