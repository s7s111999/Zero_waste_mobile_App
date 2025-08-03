import 'dart:convert';
import 'package:http/http.dart' as http;

Future<Map<String, dynamic>> registerUser(
    String name, String email, String password, String role) async {
  final response = await http.post(
    Uri.parse('https://your-api-endpoint.com/register'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'name': name,
      'email': email,
      'password': password,
      'role': role,
    }),
  );

  try {
    final data = jsonDecode(response.body);

    if (response.statusCode == 200 || response.statusCode == 400) {
      return data;
    } else {
      throw Exception(data['message'] ?? 'Unexpected server error');
    }
  } on FormatException catch (_) {
    throw Exception('the email is already used');
  } catch (e) {
    throw Exception('Registration error: ${e.toString()}');
  }
}
