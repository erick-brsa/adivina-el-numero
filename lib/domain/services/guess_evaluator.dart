import '../models/guess_feedback.dart';

class GuessEvaluator {
  const GuessEvaluator();

  GuessFeedback evaluate({required int guess, required int secret}) {
    if (guess == secret) return GuessFeedback.correct;
    return guess < secret
        ? GuessFeedback.secretIsHigher
        : GuessFeedback.secretIsLower;
  }
}
