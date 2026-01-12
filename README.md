# kids_math_generator

A Flutter/Dart library to generate math questions for grades 1–6, ported from the original [kids-math-generator](https://github.com/serkanalgur/kids-math-generator) TypeScript package.

- **Zero runtime dependencies**
- **Deterministic option** via `seed`

## Key features
- Generate grade-appropriate math questions (grades 1–6)
- Difficulty levels: `easy`, `medium`, `hard`, `veryHard`
- Mixed-operation questions (e.g., `(6 × 4) - 5 = ?`) for higher grades
- Missing-operand (reverse) questions (e.g., `? × 12 = 144`) for advanced practice

## Quick usage

```dart
import 'package:kids_math_generator/kids_math_generator.dart';

void main() {
  // Explicit multiplication question
  final q1 = KidsMathGenerator.generateQuestion(
    grade: 3, 
    operation: Operation.mul, 
    difficulty: Difficulty.easy, 
    seed: 42,
  );
  print('${q1.text} → ${q1.answer}');

  // Explicit mixed question (available for grade >= 5)
  final mixed = KidsMathGenerator.generateQuestion(
    grade: 5, 
    operation: Operation.mixed, 
    difficulty: Difficulty.hard, 
    seed: 123,
  );
  print('${mixed.text} → ${mixed.answer}');

  // Missing-operand (reverse) question example
  // For deterministic transformation, use the helper
  final base = KidsMathGenerator.generateQuestion(
    grade: 6, 
    operation: Operation.add, 
    difficulty: Difficulty.hard, 
    seed: 7,
  );
  final rng = makeRng(1); // deterministic helper RNG
  final missing = makeMissingOperandQuestion(base, rng);
  print('${missing.text} → ${missing.answer}');
}
```

## Notes
- If `operation` is omitted, the generator will pick an operation appropriate for the grade and difficulty. For grades >= 5 and harder difficulties, it may produce mixed problems.
- Missing-operand reverse questions are automatically produced sometimes for grade >= 6 when `difficulty` allows it; the `makeMissingOperandQuestion` helper is provided for explicit transformations.

## Run tests locally:

```bash
flutter test
```
