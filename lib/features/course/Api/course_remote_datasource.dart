import 'dart:convert';
import 'package:http/http.dart' as http;
import '../data/models/course_model.dart';

class CourseRemoteDataSource {
  static const baseUrl = 'https://linguaaio.com/api';

  Future<CourseModel> getCourse(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/courses/$id'));

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return CourseModel.fromJson(json['Data']['course']);
    } else {
      throw Exception('Server Error');
    }
  }
}
