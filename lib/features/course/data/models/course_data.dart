import 'package:lingua/Screens/coursesAPI.dart';

class CourseData {
  final Course course;

  CourseData({required this.course});

  factory CourseData.fromJson(Map<String, dynamic> json) {
    return CourseData(course: Course.fromJson(json['course']));
  }
}
