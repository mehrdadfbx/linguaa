import 'lesson_model.dart';

class LevelDetailModel {
  final int id;
  final String title;
  final int courseId;
  final int priority;

  final String primaryColor;
  final String secondaryColor;

  final List<LessonModel> lessons;

  LevelDetailModel({
    required this.id,
    required this.title,
    required this.courseId,
    required this.priority,
    required this.primaryColor,
    required this.secondaryColor,
    required this.lessons,
  });

  factory LevelDetailModel.fromJson(Map<String, dynamic> json) {
    final lessons = (json["lessons"] as List)
        .map((e) => LessonModel.fromJson(e))
        .toList();

    lessons.sort((a, b) => a.priority.compareTo(b.priority));

    return LevelDetailModel(
      id: json["id"],
      title: json["title"],
      courseId: json["course_id"],
      priority: json["priority"],
      primaryColor: json["primary_color"],
      secondaryColor: json["secondary_color"],
      lessons: lessons,
    );
  }
}
