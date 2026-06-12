import 'package:equatable/equatable.dart';

import '../../domain/models/difficulty.dart';
import '../../domain/models/game_result.dart';

enum GameStatus { playing, won, lost }

class GameState extends Equatable {
  const GameState({
    required this.difficulty,
    required this.secretNumber,
    required this.attemptsMade,
    required this.greaterThanGuesses,
    required this.lessThanGuesses,
    required this.history,
    required this.status,
    this.errorMessage,
  });

  final Difficulty difficulty;
  final int secretNumber;
  final int attemptsMade;
  final List<int> greaterThanGuesses;
  final List<int> lessThanGuesses;
  final List<GameResult> history;
  final GameStatus status;
  final String? errorMessage;

  int get maxAttempts => difficulty.maxAttempts;
  int get attemptsRemaining => maxAttempts - attemptsMade;
  bool get isPlaying => status == GameStatus.playing;
  bool get isGameOver => status != GameStatus.playing;

  GameState copyWith({
    Difficulty? difficulty,
    int? secretNumber,
    int? attemptsMade,
    List<int>? greaterThanGuesses,
    List<int>? lessThanGuesses,
    List<GameResult>? history,
    GameStatus? status,
    String? errorMessage,
    bool clearError = false,
  }) {
    return GameState(
      difficulty: difficulty ?? this.difficulty,
      secretNumber: secretNumber ?? this.secretNumber,
      attemptsMade: attemptsMade ?? this.attemptsMade,
      greaterThanGuesses: greaterThanGuesses ?? this.greaterThanGuesses,
      lessThanGuesses: lessThanGuesses ?? this.lessThanGuesses,
      history: history ?? this.history,
      status: status ?? this.status,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        difficulty,
        secretNumber,
        attemptsMade,
        greaterThanGuesses,
        lessThanGuesses,
        history,
        status,
        errorMessage,
      ];
}
