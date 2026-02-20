import 'package:flutter/material.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_config.dart';

class AuthApiService {

  static Future<Map<String, dynamic>?> recruiterLogin({
    required String email,
    required String password,
  }) async {

    final response = await ApiClient.post(
      "recruiter-auth/recruiter-login",
      customBaseUrl: ApiConfig.authUrl,
      headers: {
        "X-Client": "recruiter",
      },
      body: {
        "email": email,
        "password": password,
      },
    );

    debugPrint("FULL LOGIN RESPONSE: $response");

    if (response["access_token"] != null) {
      return {
        "token": response["access_token"],
        "nickname": response["user"]["nickname"],   // ✅ extract nickname
        "picture": response["user"]["picture"],     // optional
      };
    }

    return null;
  }

}
