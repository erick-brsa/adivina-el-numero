enum Difficulty {
  facil(label: 'Fácil', maxNumber: 10, maxAttempts: 5),
  normal(label: 'Normal', maxNumber: 20, maxAttempts: 8),
  dificil(label: 'Difícil', maxNumber: 100, maxAttempts: 15),
  extremo(label: 'Extremo', maxNumber: 1000, maxAttempts: 25);

  const Difficulty({
    required this.label,
    required this.maxNumber,
    required this.maxAttempts,
  });

  final String label;
  final int maxNumber;
  final int maxAttempts;

  int get minNumber => 1;
}
