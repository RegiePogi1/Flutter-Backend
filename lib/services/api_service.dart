import 'dart:convert';
import 'package:flutter/foundation.dart'; // for kIsWeb
import 'package:http/http.dart' as http;

class ApiService {
  static const _localIp = "192.168.100.37"; // your PC's local IP
  static final baseUrl = kIsWeb
      ? "http://localhost:3000/api/auth"
      : "http://$_localIp:3000/api/auth";

  // Signup with username, email & password
  static Future<bool> signup(String username, String email, String password) async {
    try {
      final res = await http.post(
        Uri.parse("$baseUrl/signup"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": username,
          "email": email,
          "password": password,
        }),
      );
      return res.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  // Login and return user data
  static Future<Map<String, dynamic>?> loginWithUsername(String email, String password) async {
    try {
      final res = await http.post(
        Uri.parse("$baseUrl/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        // ignore: avoid_print
        print("Login response: $data"); // ✅ Debugging
        return data;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}