import 'lesson_entity.dart';

class LevelDetailEntity {
  final int id;
  final String title;
  final List<LessonEntity> lessons;

  final String primaryColor;
  final String secondaryColor;

  LevelDetailEntity({
    required this.id,
    required this.title,
    required this.lessons,
    required this.primaryColor,
    required this.secondaryColor,
  });
}
