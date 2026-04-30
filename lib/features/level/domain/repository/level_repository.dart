import '../entities/level_detail_entity.dart';

abstract class LevelRepository {
  Future<LevelDetailEntity> getLevel(int id);
}
