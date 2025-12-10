// lib/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl =
      'https://linguaaio.com/api'; // آدرس API خودت رو بذار

  Future<Map<String, dynamic>> sendOTP(String phoneNumber) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/otp/send'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'phone': phoneNumber,
          // اگر پارامترهای دیگری نیاز هست اینجا اضافه کن
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
          'message': 'کد با موفقیت ارسال شد',
        };
      } else {
        return {
          'success': false,
          'message': 'خطا در ارسال کد. کد وضعیت: ${response.statusCode}',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'خطای شبکه: $e'};
    }
  }
}
