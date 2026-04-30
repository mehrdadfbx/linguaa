class LevelModel {
  final int id;
  final String title;
  final int courseId;
  final int priority;
  final String primaryColor;
  final String secondaryColor;

  LevelModel({
    required this.id,
    required this.title,
    required this.courseId,
    required this.priority,
    required this.primaryColor,
    required this.secondaryColor,
  });

  factory LevelModel.fromJson(Map<String, dynamic> json) {
    return LevelModel(
      id: json['id'],
      title: json['title'],
      courseId: json['course_id'],
      priority: json['priority'],
      primaryColor: json['primary_color'],
      secondaryColor: json['secondary_color'],
    );
  }
}
