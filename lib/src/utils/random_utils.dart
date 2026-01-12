import 'dart:math';

abstract class RNG {
  double rand();
  int randInt(int min, int max);
}

class SeededRNG implements RNG {
  int _state;

  SeededRNG(int? seed) : _state = (seed ?? Random().nextInt(0xFFFFFFFF)) >>> 0;

  @override
  double rand() {
    // LCG parameters (Numerical Recipes)
    _state = (_state * 1664525 + 1013904223) >>> 0;
    return _state / 0x100000000; // 2^32
  }

  @override
  int randInt(int min, int max) {
    if (min > max) throw ArgumentError('min > max');
    return (rand() * (max - min + 1)).floor() + min;
  }
}

class DefaultRNG implements RNG {
  final Random _random = Random();

  @override
  double rand() => _random.nextDouble();

  @override
  int randInt(int min, int max) {
    if (min > max) throw ArgumentError('min > max');
    return _random.nextInt(max - min + 1) + min;
  }
}

RNG makeRng(int? seed) {
  if (seed == null) {
    return DefaultRNG();
  }
  return SeededRNG(seed);
}
