import '../models/difficulty.dart';

sealed class GuessValidationResult {
  const GuessValidationResult();
}

final class GuessAccepted extends GuessValidationResult {
  const GuessAccepted(this.value);

  final int value;
}

final class GuessRejected extends GuessValidationResult {
  const GuessRejected(this.message);

  final String message;
}

class GuessValidator {
  const GuessValidator();

  GuessValidationResult validate(String rawValue, Difficulty difficulty) {
    final input = rawValue.trim();

    if (input.isEmpty) {
      return const GuessRejected('Ingresa un número para continuar.');
    }

    final value = int.tryParse(input);
    if (value == null) {
      return const GuessRejected('Solo se permiten números enteros.');
    }

    if (value < difficulty.minNumber || value > difficulty.maxNumber) {
      return GuessRejected(
        'El número debe estar entre ${difficulty.minNumber} y ${difficulty.maxNumber}.',
      );
    }

    return GuessAccepted(value);
  }
}
