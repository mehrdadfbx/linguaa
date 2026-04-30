import 'level_entity.dart';

class CourseEntity {
  final int id;
  final String title;
  final List<LevelEntity> levels;

  CourseEntity({required this.id, required this.title, required this.levels});
}
