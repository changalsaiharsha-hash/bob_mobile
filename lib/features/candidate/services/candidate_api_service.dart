import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/network/api_client.dart';

class CandidateApiService {

  /// 🔹 Common method to get saved token
  static Future<String> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("auth_token");

    if (token == null || token.isEmpty) {
      throw Exception("Token not found. Please login again.");
    }

    return token;
  }

  /// 🔹 Get candidate documents
  static Future<List<dynamic>> fetchDocuments(String candidateId) async {
    debugPrint("fetchDocuments started");

    final token = await _getToken();

    final response = await ApiClient.get(
      "recruiter/document-verification/get-screening-committee/$candidateId",
      headers: {
        "X-Client": "recruiter",
        "Authorization": "Bearer $token",
      },
    );

    debugPrint("fetchDocuments success");

    if (response["data"] is List) {
      return response["data"];
    }

    return [];
  }

  /// 🔹 Get candidate profile list (GET)
  static Future<List<dynamic>> fetchCandidateProfiles() async {
    final token = await _getToken();

    final response = await ApiClient.get(
      "candidate/profile/get-details",
      headers: {
        "X-Client": "recruiter",
        "Authorization": "Bearer $token",
      },
    );

    if (response["data"] is List) {
      return response["data"];
    }

    return [];
  }

  /// 🔹 Get Candidate Screening Details (POST - PAGINATED)
  static Future<List<dynamic>> fetchZonalCandidates({
    required String date,
  }) async {

    final token = await _getToken();

    final response = await ApiClient.get(
      "recruiter/zonal-verification/candidates?date=$date",
      headers: {
        "X-Client": "recruiter",
        "Authorization": "Bearer $token",
      },
    );

    if (response["data"] is List) {
      return response["data"];
    }

    return [];
  }

}
