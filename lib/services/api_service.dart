import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = 'https://linguaaio.com/api';
  static const int timeoutSeconds = 30;

  // بررسی اتصال اینترنت
  Future<bool> hasInternetConnection() async {
    try {
      final result = await InternetAddress.lookup(
        'google.com',
      ).timeout(const Duration(seconds: 5));
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  String normalizePhone(String phone) {
    phone = phone.trim();
    if (phone.startsWith('0')) {
      phone = phone.substring(1);
    }
    return phone;
  }

  Future<Map<String, dynamic>> sendOTP(String phoneNumber) async {
    // ابتدا بررسی اتصال اینترنت
    if (!await hasInternetConnection()) {
      return {
        'success': false,
        'message': 'اتصال اینترنت برقرار نیست. لطفا اینترنت خود را بررسی کنید.',
      };
    }

    try {
      final normalizedPhone = normalizePhone(phoneNumber);

      final response = await http
          .post(
            Uri.parse('$baseUrl/auth/otp/send'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode({'phone': normalizedPhone}),
          )
          .timeout(const Duration(seconds: timeoutSeconds));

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
    } on SocketException catch (e) {
      return {
        'success': false,
        'message': 'خطا در اتصال به سرور. لطفا اینترنت خود را بررسی کنید.',
        'error': e.toString(),
      };
    } on http.ClientException catch (e) {
      return {
        'success': false,
        'message': 'خطا در ارتباط با سرور. دامنه ممکن است نامعتبر باشد.',
        'error': e.toString(),
      };
    } catch (e) {
      return {'success': false, 'message': 'خطای ناشناخته: $e'};
    }
  }

  Future<Map<String, dynamic>> verifyOTP(String phone, String otp) async {
    // بررسی اتصال اینترنت
    if (!await hasInternetConnection()) {
      return {
        'success': false,
        'message': 'اتصال اینترنت برقرار نیست. لطفا اینترنت خود را بررسی کنید.',
      };
    }

    try {
      final normalizedPhone = normalizePhone(phone);

      final response = await http
          .post(
            Uri.parse('$baseUrl/auth/otp/confirm'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode({'phone': normalizedPhone, 'otp': otp}),
          )
          .timeout(const Duration(seconds: timeoutSeconds));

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
    } on SocketException catch (e) {
      return {
        'success': false,
        'message': 'خطا در اتصال به سرور. لطفا اینترنت خود را بررسی کنید.',
        'error': e.toString(),
      };
    } on http.ClientException catch (e) {
      return {
        'success': false,
        'message': 'خطا در ارتباط با سرور',
        'error': e.toString(),
      };
    } catch (e) {
      return {'success': false, 'message': 'Network error: $e'};
    }
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');
    return token != null;
  }
}
