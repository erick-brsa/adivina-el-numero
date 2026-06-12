import 'package:equatable/equatable.dart';

import '../../domain/models/difficulty.dart';

sealed class GameEvent extends Equatable {
  const GameEvent();

  @override
  List<Object?> get props => [];
}

final class DifficultySelected extends GameEvent {
  const DifficultySelected(this.difficulty);

  final Difficulty difficulty;

  @override
  List<Object?> get props => [difficulty];
}

final class GuessSubmitted extends GameEvent {
  const GuessSubmitted(this.rawValue);

  final String rawValue;

  @override
  List<Object?> get props => [rawValue];
}

final class GameRestarted extends GameEvent {
  const GameRestarted();
}
