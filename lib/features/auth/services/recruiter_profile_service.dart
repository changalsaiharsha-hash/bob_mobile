import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/network/api_client.dart';

class RecruiterProfileService {

  static Future<String?> fetchRecruiterName() async {

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("auth_token");

    if (token == null) return null;

    final response = await ApiClient.get(
      "recruiter/profile/get-details",
      headers: {
        "X-Client": "recruiter",
        "Authorization": "Bearer $token",
      },
    );

    return response["data"]["fullName"];   // adjust key based on API
  }
}
