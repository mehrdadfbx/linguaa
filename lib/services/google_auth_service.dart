import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class GoogleAuthService {
  static const String webClientId =
      '277011412829-v8bqgrn0fp4sduic63d39q0vpjjo6akl.apps.googleusercontent.com';
  static const String apiUrl = 'https://linguaaio.com/api/auth/google';

  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
    clientId: webClientId, // مهم: Web Client ID
  );

  Future<String?> signInAndGetApiToken() async {
    try {
      final GoogleSignInAccount? user = await _googleSignIn.signIn();
      if (user == null) return null;

      final GoogleSignInAuthentication auth = await user.authentication;
      final String? idToken = auth.idToken;
      if (idToken == null) throw Exception('No ID token');

      // ارسال به بک‌اند لاراول
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'token': idToken}), // نام فیلد مطابق لاراول
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['api_token']; // یا access_token
      } else {
        throw Exception('Server error: ${response.body}');
      }
    } catch (e) {
      print('Google Sign-In error: $e');
      return null;
    }
  }
}
