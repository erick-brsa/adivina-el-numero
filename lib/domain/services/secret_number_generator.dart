import 'dart:math';

abstract interface class SecretNumberGenerator {
  int generate({required int min, required int max});
}

class RandomSecretNumberGenerator implements SecretNumberGenerator {
  RandomSecretNumberGenerator([Random? random]) : _random = random ?? Random();

  final Random _random;

  @override
  int generate({required int min, required int max}) {
    return min + _random.nextInt(max - min + 1);
  }
}
