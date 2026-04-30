import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repository/course_repository.dart';
import 'course_event.dart';
import 'course_state.dart';

class CourseBloc extends Bloc<CourseEvent, CourseState> {
  final CourseRepository repository;

  CourseBloc(this.repository) : super(CourseInitial()) {
    on<FetchCourse>((event, emit) async {
      emit(CourseLoading());

      try {
        final course = await repository.getCourse(event.id);
        emit(CourseLoaded(course));
      } catch (e) {
        emit(CourseError(e.toString()));
      }
    });
  }
}
