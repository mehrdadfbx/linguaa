// lib/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'https://linguaaio.com/api';

  /// پاکسازی شماره و حذف خودکار صفر اول
  String normalizePhone(String phone) {
    phone = phone.trim();
    if (phone.startsWith('0')) {
      phone = phone.substring(1);
    }
    return phone;
  }

  Future<Map<String, dynamic>> sendOTP(String phoneNumber) async {
    try {
      // شماره‌ی نرمال‌شده بدون صفر اول
      final normalizedPhone = normalizePhone(phoneNumber);

      final response = await http.post(
        Uri.parse('$baseUrl/auth/otp/send'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({'phone': normalizedPhone}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return {
          'success': true,
          'data': data,
          'normalizedPhone': normalizedPhone,
          'message': 'کد با موفقیت ارسال شد',
        };
      } else {
        return {
          'success': false,
          'message': 'خطا در ارسال کد. وضعیت: ${response.statusCode}',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'خطای شبکه: $e'};
    }
  }

  Future<Map<String, dynamic>> verifyOTP(String phone, String otp) async {
    try {
      // شماره را اینجا هم نرمال می‌کنیم تا همیشه بدون صفر ارسال شود
      final normalizedPhone = normalizePhone(phone);

      final response = await http.post(
        Uri.parse('$baseUrl/auth/otp/confirm'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({'phone': normalizedPhone, 'otp': otp}),
      );

      final res = jsonDecode(response.body);

      if (response.statusCode == 200 && res["Code"] == 200) {
        return {
          'success': true,
          'token': res["Data"][0]["token"],
          'user': res["Data"][0]["user"],
        };
      } else {
        return {
          'success': false,
          'message': res["Message"] ?? 'Verification failed',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error: $e'};
    }
  }
}
