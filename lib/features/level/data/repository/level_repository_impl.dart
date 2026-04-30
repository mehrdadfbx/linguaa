import '../../domain/entities/lesson_entity.dart';
import '../../domain/entities/level_detail_entity.dart';
import '../../domain/repository/level_repository.dart';

import '../datasource/level_remote_datasource.dart';

class LevelRepositoryImpl implements LevelRepository {
  final LevelRemoteDataSource remote;

  LevelRepositoryImpl(this.remote);

  @override
  Future<LevelDetailEntity> getLevel(int id) async {
    final model = await remote.getLevel(id);

    return LevelDetailEntity(
      id: model.id,
      title: model.title,

      primaryColor: model.primaryColor,
      secondaryColor: model.secondaryColor,

      lessons: model.lessons
          .map(
            (e) => LessonEntity(id: e.id, title: e.title, priority: e.priority),
          )
          .toList(),
    );
  }
}
