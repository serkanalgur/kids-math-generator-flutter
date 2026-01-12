import 'dart:math' as math;
import '../models.dart';
import '../rules/rules.dart';
import '../utils/random_utils.dart';

Question generateAddQuestion({
  required int grade,
  required Difficulty difficulty,
  required RNG rng,
  int? seed,
}) {
  final range = getNumberRangeForGrade(grade);
  final modifiers = getDifficultyModifiers(difficulty);

  final maxVal = math.max(range.min, (range.max * modifiers.scale).floor());

  int a = rng.randInt(range.min, math.max(range.min, maxVal));
  int b = rng.randInt(range.min, math.max(range.min, maxVal));

  if (!modifiers.allowCarry) {
    while (((a % 10) + (b % 10)) >= 10) {
      b = rng.randInt(range.min, math.max(range.min, maxVal));
    }
  }

  return Question(
    text: '$a + $b = ?',
    answer: a + b,
    operation: Operation.add,
    operands: [a, b],
    grade: grade,
    difficulty: difficulty,
    seed: seed,
  );
}

Question generateSubQuestion({
  required int grade,
  required Difficulty difficulty,
  required RNG rng,
  int? seed,
}) {
  final range = getNumberRangeForGrade(grade);
  final modifiers = getDifficultyModifiers(difficulty);

  final maxVal = math.max(range.min, (range.max * modifiers.scale).floor());

  int a = rng.randInt(range.min, math.max(range.min, maxVal));
  int b = rng.randInt(range.min, math.max(range.min, maxVal));

  if (grade < 5) {
    if (a < b) {
      final temp = a;
      a = b;
      b = temp;
    }
  }

  return Question(
    text: '$a - $b = ?',
    answer: a - b,
    operation: Operation.sub,
    operands: [a, b],
    grade: grade,
    difficulty: difficulty,
    seed: seed,
  );
}

Question generateMulQuestion({
  required int grade,
  required Difficulty difficulty,
  required RNG rng,
  int? seed,
}) {
  final range = getNumberRangeForGrade(grade);
  final modifiers = getDifficultyModifiers(difficulty);

  int a;
  int b;

  if (grade == 3) {
    a = rng.randInt(1, 10);
    b = rng.randInt(1, 10);
  } else if (grade == 4) {
    a = rng.randInt(10, 99);
    b = rng.randInt(2, 9);
  } else {
    final maxA = math.max(1, (range.max * modifiers.scale * 0.1).floor());
    a = rng.randInt(1, math.max(1, maxA));
    b = rng.randInt(1, math.max(1, (12 * modifiers.scale).floor()));
  }

  return Question(
    text: '$a × $b = ?',
    answer: a * b,
    operation: Operation.mul,
    operands: [a, b],
    grade: grade,
    difficulty: difficulty,
    seed: seed,
  );
}

Question generateDivQuestion({
  required int grade,
  required Difficulty difficulty,
  required RNG rng,
  int? seed,
}) {
  final range = getNumberRangeForGrade(grade);
  final modifiers = getDifficultyModifiers(difficulty);

  if (grade == 3) {
    final b = rng.randInt(1, 10);
    final answer = rng.randInt(1, 10);
    final a = b * answer;
    return Question(
      text: '$a ÷ $b = ?',
      answer: answer,
      operation: Operation.div,
      operands: [a, b],
      grade: grade,
      difficulty: difficulty,
      seed: seed,
    );
  }

  final maxDivisor = math.max(1, (range.max * modifiers.scale * 0.01).floor());
  final divisor = rng.randInt(1, maxDivisor);

  int quotient = rng.randInt(
    0,
    math.max(0, (range.max * modifiers.scale * 0.01).floor()),
  );
  int dividend = divisor * quotient;

  if (modifiers.allowRemainder) {
    dividend += rng.randInt(0, math.max(0, divisor - 1));
  }

  return Question(
    text: '$dividend ÷ $divisor = ?',
    answer: (dividend / divisor).floor(),
    operation: Operation.div,
    operands: [dividend, divisor],
    grade: grade,
    difficulty: difficulty,
    seed: seed,
  );
}

Question generateMixedQuestion({
  required int grade,
  required Difficulty difficulty,
  required RNG rng,
  int? seed,
}) {
  final ops = [Operation.add, Operation.sub, Operation.mul, Operation.div];
  final op = ops[rng.randInt(0, 3)];

  switch (op) {
    case Operation.add:
      return generateAddQuestion(
        grade: grade,
        difficulty: difficulty,
        rng: rng,
        seed: seed,
      );
    case Operation.sub:
      return generateSubQuestion(
        grade: grade,
        difficulty: difficulty,
        rng: rng,
        seed: seed,
      );
    case Operation.mul:
      return generateMulQuestion(
        grade: grade,
        difficulty: difficulty,
        rng: rng,
        seed: seed,
      );
    case Operation.div:
      return generateDivQuestion(
        grade: grade,
        difficulty: difficulty,
        rng: rng,
        seed: seed,
      );
    default:
      return generateAddQuestion(
        grade: grade,
        difficulty: difficulty,
        rng: rng,
        seed: seed,
      );
  }
}

Question makeMissingOperandQuestion(Question q, RNG rng) {
  final operands = q.operands;
  if (operands.length < 2) return q;

  final missingIdx = rng.randInt(0, 1);
  final a = missingIdx == 0 ? '_' : operands[0].toString();
  final b = missingIdx == 1 ? '_' : operands[1].toString();

  String symbol = '';
  switch (q.operation) {
    case Operation.add:
      symbol = '+';
      break;
    case Operation.sub:
      symbol = '-';
      break;
    case Operation.mul:
      symbol = '×';
      break;
    case Operation.div:
      symbol = '÷';
      break;
    default:
      symbol = '?';
  }

  return Question(
    text: '$a $symbol $b = ${q.answer}',
    answer: operands[missingIdx],
    operation: q.operation,
    operands: q.operands,
    grade: q.grade,
    difficulty: q.difficulty,
    seed: q.seed,
  );
}
