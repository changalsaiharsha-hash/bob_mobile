import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'api_config.dart';

void logPrint(dynamic msg) {
  if (kDebugMode) {
    debugPrint(msg.toString(), wrapWidth: 1024);
  }
}

class ApiClient {

  /// =========================
  /// 🔹 GET METHOD
  /// =========================
  static Future<dynamic> get(
      String endpoint, {
        Map<String, String>? headers,
      }) async {

    final url = Uri.parse("${ApiConfig.baseUrl}$endpoint");

    debugPrint("GET API HIT");
    debugPrint("URL: $url");
    debugPrint("HEADERS: $headers");

    try {
      final response = await http.get(
        url,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          if (headers != null) ...headers,
        },
      );

      debugPrint("STATUS CODE: ${response.statusCode}");
      debugPrint("RAW BODY: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception(
          "HTTP ${response.statusCode} → ${response.body}",
        );
      }
    } catch (e, s) {
      logPrint("GET API ERROR: $e");
      logPrint("STACKTRACE: $s");
      rethrow;
    }
  }

  /// =========================
  /// 🔹 POST METHOD
  /// =========================
  static Future<dynamic> post(
      String endpoint, {
        String? customBaseUrl,
        Map<String, String>? headers,
        dynamic body,
      }) async {

    final base = customBaseUrl ?? ApiConfig.baseUrl;
    final url = Uri.parse("$base$endpoint");

    debugPrint("POST API HIT");
    debugPrint("URL: $url");
    debugPrint("HEADERS: $headers");
    debugPrint("BODY: $body");

    try {
      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          if (headers != null) ...headers,
        },
        body: jsonEncode(body),
      );

      debugPrint("STATUS CODE: ${response.statusCode}");
      debugPrint("RAW BODY: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception(
          "HTTP ${response.statusCode} → ${response.body}",
        );
      }
    } catch (e, s) {
      logPrint("POST API ERROR: $e");
      logPrint("STACKTRACE: $s");
      rethrow;
    }
  }
}
