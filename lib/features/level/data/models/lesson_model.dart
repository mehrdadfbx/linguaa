class LessonModel {
  final int id;
  final String title;
  final int levelId;
  final int priority;

  LessonModel({
    required this.id,
    required this.title,
    required this.levelId,
    required this.priority,
  });

  factory LessonModel.fromJson(Map<String, dynamic> json) {
    return LessonModel(
      id: json["id"],
      title: json["title"],
      levelId: json["level_id"],
      priority: json["priority"],
    );
  }
}
