import '../../domain/entities/course_entity.dart';

abstract class CourseState {}

class CourseInitial extends CourseState {}

class CourseLoading extends CourseState {}

class CourseLoaded extends CourseState {
  final CourseEntity course;

  CourseLoaded(this.course);
}

class CourseError extends CourseState {
  final String message;

  CourseError(this.message);
}
