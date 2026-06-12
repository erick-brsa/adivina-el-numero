import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/models/difficulty.dart';
import '../../domain/models/game_result.dart';
import '../../domain/models/guess_feedback.dart';
import '../../domain/services/guess_evaluator.dart';
import '../../domain/services/guess_validator.dart';
import '../../domain/services/secret_number_generator.dart';
import 'game_event.dart';
import 'game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  GameBloc({
    required SecretNumberGenerator numberGenerator,
    Difficulty initialDifficulty = Difficulty.facil,
  })  : _numberGenerator = numberGenerator,
        super(
          _newGame(
            numberGenerator,
            initialDifficulty,
            history: const [],
          ),
        ) {
    on<DifficultySelected>(_onDifficultySelected);
    on<GuessSubmitted>(_onGuessSubmitted);
    on<GameRestarted>(_onGameRestarted);
  }

  final SecretNumberGenerator _numberGenerator;
  final GuessValidator _validator = const GuessValidator();
  final GuessEvaluator _evaluator = const GuessEvaluator();

  void _onDifficultySelected(DifficultySelected event, Emitter<GameState> emit) {
    if (event.difficulty == state.difficulty) return;
    emit(_newGame(_numberGenerator, event.difficulty, history: state.history));
  }

  void _onGameRestarted(GameRestarted event, Emitter<GameState> emit) {
    emit(_newGame(_numberGenerator, state.difficulty, history: state.history));
  }

  void _onGuessSubmitted(GuessSubmitted event, Emitter<GameState> emit) {
    if (state.isGameOver) return;

    final validation = _validator.validate(event.rawValue, state.difficulty);
    if (validation is GuessRejected) {
      emit(state.copyWith(errorMessage: validation.message));
      return;
    }

    final guess = (validation as GuessAccepted).value;
    final feedback = _evaluator.evaluate(guess: guess, secret: state.secretNumber);
    final attemptsMade = state.attemptsMade + 1;

    switch (feedback) {
      case GuessFeedback.correct:
        emit(
          state.copyWith(
            attemptsMade: attemptsMade,
            status: GameStatus.won,
            history: [_resultFor(didWin: true), ...state.history],
            clearError: true,
          ),
        );
      case GuessFeedback.secretIsHigher:
        emit(
          _afterWrongGuess(
            attemptsMade: attemptsMade,
            greaterThanGuesses: [...state.greaterThanGuesses, guess],
            lessThanGuesses: state.lessThanGuesses,
          ),
        );
      case GuessFeedback.secretIsLower:
        emit(
          _afterWrongGuess(
            attemptsMade: attemptsMade,
            greaterThanGuesses: state.greaterThanGuesses,
            lessThanGuesses: [...state.lessThanGuesses, guess],
          ),
        );
    }
  }

  GameState _afterWrongGuess({
    required int attemptsMade,
    required List<int> greaterThanGuesses,
    required List<int> lessThanGuesses,
  }) {
    final attemptsExhausted = attemptsMade >= state.maxAttempts;
    return state.copyWith(
      attemptsMade: attemptsMade,
      greaterThanGuesses: greaterThanGuesses,
      lessThanGuesses: lessThanGuesses,
      status: attemptsExhausted ? GameStatus.lost : GameStatus.playing,
      history: attemptsExhausted
          ? [_resultFor(didWin: false), ...state.history]
          : state.history,
      clearError: true,
    );
  }

  GameResult _resultFor({required bool didWin}) {
    return GameResult(secretNumber: state.secretNumber, didWin: didWin);
  }

  static GameState _newGame(
    SecretNumberGenerator generator,
    Difficulty difficulty, {
    required List<GameResult> history,
  }) {
    return GameState(
      difficulty: difficulty,
      secretNumber: generator.generate(
        min: difficulty.minNumber,
        max: difficulty.maxNumber,
      ),
      attemptsMade: 0,
      greaterThanGuesses: const [],
      lessThanGuesses: const [],
      history: history,
      status: GameStatus.playing,
    );
  }
}
