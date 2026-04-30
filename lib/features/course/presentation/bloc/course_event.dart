abstract class CourseEvent {}

class FetchCourse extends CourseEvent {
  final int id;

  FetchCourse(this.id);
}
