import '../domain/entities/level_detail_entity.dart';

abstract class LevelState {}

class LevelInitial extends LevelState {}

class LevelLoading extends LevelState {}

class LevelLoaded extends LevelState {
  final LevelDetailEntity level;

  LevelLoaded(this.level);
}

class LevelError extends LevelState {
  final String message;

  LevelError(this.message);
}
