import '../../domain/entities/course_entity.dart';
import '../../domain/entities/level_entity.dart';
import '../../domain/repository/course_repository.dart';
import '../../data/datasource/course_remote_datasource.dart';

class CourseRepositoryImpl implements CourseRepository {
  final CourseRemoteDataSource remote;

  CourseRepositoryImpl(this.remote);

  @override
  Future<CourseEntity> getCourse(int id) async {
    final model = await remote.getCourse(id);

    return CourseEntity(
      id: model.id,
      title: model.title,
      levels: model.levels
          .map(
            (e) => LevelEntity(id: e.id, title: e.title, priority: e.priority),
          )
          .toList(),
    );
  }
}
