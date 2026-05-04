import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/repository/level_repository.dart';

import 'level_event.dart';
import 'level_state.dart';

class LevelBloc extends Bloc<LevelEvent, LevelState> {
  final LevelRepository repository;

  LevelBloc(this.repository) : super(LevelInitial()) {
    on<FetchLevel>((event, emit) async {
      emit(LevelLoading());

      try {
        final level = await repository.getLevel(event.levelId);

        emit(LevelLoaded(level));
      } catch (e) {
        emit(LevelError(e.toString()));
      }
    });
  }
}
