import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/error/exceptions.dart';
import '../models/course_model.dart';

class CourseRemoteDataSource {
  static const String baseUrl = 'https://linguaaio.com/api';

  Future<CourseModel> getCourse(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/courses/$id'));

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return CourseModel.fromJson(json['Data']['course']);
    } else {
      throw ServerException('Error: ${response.statusCode}');
    }
  }
}
