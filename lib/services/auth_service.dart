import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {

  static const String baseUrl =
      "http://10.0.2.2:5270/api/Auth";

  Future<http.Response> login(
      String email,
      String password) async {

    return await http.post(
      Uri.parse("$baseUrl/login"),

      headers: {
        "Content-Type": "application/json"
      },

      body: jsonEncode({
        "email": email,
        "password": password
      }),
    );
  }

  Future<http.Response> register(
    String email,
    String password) async {

  try {

    print("CALLING REGISTER API");

    var response = await http.post(
      Uri.parse("$baseUrl/register"),

      headers: {
        "Content-Type": "application/json"
      },

      body: jsonEncode({
        "email": email,
        "password": password
      }),
    );

    print(response.statusCode);
    print(response.body);

    return response;

  } catch (e) {

    print("ERROR:");
    print(e);

    rethrow;
  }
}
}