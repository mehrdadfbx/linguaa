abstract class LevelEvent {}

class FetchLevel extends LevelEvent {
  final int levelId;

  FetchLevel(this.levelId);
}
