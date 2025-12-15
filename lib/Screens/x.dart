// file: courses_grid.dart
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:http/http.dart' as http;
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String baseUrl =
    'https://linguaaio.com/api'; // <-- اگر محلیه، توضیح پایین رو ببین
const int timeoutSeconds = 15;

class Course {
  final int id;
  final String title;
  final String? mediaUrl;

  Course({required this.id, required this.title, this.mediaUrl});

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      title: json['title'] ?? '',
      mediaUrl: json['media_url'] ?? json['mediaUrl'],
    );
  }
}

class CoursesGrid extends StatefulWidget {
  const CoursesGrid({super.key});

  @override
  State<CoursesGrid> createState() => _CoursesGridState();
}

class _CoursesGridState extends State<CoursesGrid> {
  List<Course> _courses = [];
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<bool> _checkConnectivity() async {
    final conn = await Connectivity().checkConnectivity();
    if (conn == ConnectivityResult.none) return false;
    // اختیاری: می‌تونیم یک درخواست ساده به google.com بزنیم تا قطعیت بیشتر باشه
    try {
      final result = await InternetAddress.lookup(
        'example.com',
      ).timeout(const Duration(seconds: 5));
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Future<void> _fetchData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    final hasConn = await _checkConnectivity();
    if (!hasConn) {
      setState(() {
        _isLoading = false;
        _errorMessage =
            'اتصال اینترنت برقرار نیست. (Connectivity check failed)';
      });
      return;
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');

      final url = Uri.parse(
        '$baseUrl/courses',
      ); // مثال: https://domain.com/api/courses
      final response = await http
          .get(
            url,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
              if (token != null) 'Authorization': 'Bearer $token',
            },
          )
          .timeout(const Duration(seconds: timeoutSeconds));

      // برای دیباگ: چاپ کد و بدنه
      debugPrint('GET $url -> ${response.statusCode}');
      debugPrint('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        // اطمینان از ساختار
        if ((res['Code'] == 200 ||
                res['code'] == 200 ||
                res['status'] == 'success') &&
            res['Data'] != null) {
          final List<dynamic> courseListJson =
              res['Data']['courses'] ?? res['data'] ?? [];
          setState(() {
            _courses = courseListJson.map((e) => Course.fromJson(e)).toList();
            _isLoading = false;
          });
        } else if (res['Data'] != null && res['Data'] is List) {
          // برخی API ها ممکن است مستقیم لیست برگردانند
          final List<dynamic> courseListJson = res['Data'];
          setState(() {
            _courses = courseListJson.map((e) => Course.fromJson(e)).toList();
            _isLoading = false;
          });
        } else {
          setState(() {
            _isLoading = false;
            _errorMessage =
                res['Message'] ?? res['message'] ?? 'پاسخ نامعتبر از سرور';
          });
        }
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage =
              'خطای سرور: ${response.statusCode}. برای اطلاعات بیشتر کنسول را بررسی کن.';
        });
      }
    } on SocketException catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'خطای شبکه (SocketException): $e';
      });
    } on FormatException catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'خطای تبدیل JSON: $e';
      });
    } on http.ClientException catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'ClientException: $e';
      });
    } on Exception catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'خطای ناشناخته: $e';
      });
    }
  }

  Widget _buildCourseIcon(
    String label,
    String? networkSvgUrl,
    double containerWidth,
    double screenHeight,
  ) {
    return SizedBox(
      width: containerWidth,
      child: Column(
        children: [
          Container(
            width: containerWidth * 0.89,
            height: screenHeight * 0.070,
            decoration: BoxDecoration(
              color: const Color(0xFFE0F7FA),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFF80DEEA), width: 1.5),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: screenHeight * 0.001,
                    bottom: screenHeight * 0.005,
                  ),
                  child: networkSvgUrl != null && networkSvgUrl.isNotEmpty
                      ? SvgPicture.network(
                          networkSvgUrl,
                          width: containerWidth * 0.43,
                          height: containerWidth * 0.43,
                          placeholderBuilder: (context) => const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        )
                      : Icon(
                          Icons.school,
                          size: containerWidth * 0.43,
                          color: Colors.grey,
                        ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w700,
                      fontSize: containerWidth * 0.14,
                      color: Colors.black87,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        final screenHeight = MediaQuery.of(context).size.height;
        final iconWidth = screenWidth * 0.17;
        final spacing = screenWidth * 0.01;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
          child: Container(
            padding: EdgeInsets.all(screenWidth * 0.025),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _errorMessage.isNotEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(_errorMessage),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: _fetchData,
                          child: const Text('تلاش مجدد'),
                        ),
                      ],
                    ),
                  )
                : _courses.isEmpty
                ? Center(child: Text('دوره‌ای یافت نشد.'))
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _courses.map((course) {
                        return Row(
                          children: [
                            _buildCourseIcon(
                              course.title,
                              course.mediaUrl,
                              iconWidth,
                              screenHeight,
                            ),
                            SizedBox(width: spacing),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
          ),
        );
      },
    );
  }
}
