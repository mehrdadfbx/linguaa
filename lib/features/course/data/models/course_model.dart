import 'level_model.dart';

class CourseModel {
  final int id;
  final String title;
  final List<LevelModel> levels;

  CourseModel({required this.id, required this.title, required this.levels});

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    final levels = (json['levels'] as List)
        .map((e) => LevelModel.fromJson(e))
        .toList();

    levels.sort((a, b) => a.priority.compareTo(b.priority));

    return CourseModel(id: json['id'], title: json['title'], levels: levels);
  }
}
