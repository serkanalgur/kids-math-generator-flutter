export 'src/models.dart';
export 'src/utils/random_utils.dart' show RNG, makeRng;
export 'src/generators/generators.dart' show makeMissingOperandQuestion;

import 'src/models.dart';
import 'src/utils/random_utils.dart';
import 'src/rules/rules.dart';
import 'src/generators/generators.dart';

class KidsMathGenerator {
  static Question generateQuestion({
    required int grade,
    Operation? operation,
    Difficulty difficulty = Difficulty.easy,
    int? seed,
  }) {
    final rng = makeRng(seed);
    final modifiers = getDifficultyModifiers(difficulty);

    Operation op;
    if (operation != null) {
      op = operation;
    } else {
      if (grade >= 5 && modifiers.allowMixed && rng.rand() < 0.25) {
        op = Operation.mixed;
      } else {
        final ops = [
          Operation.add,
          Operation.sub,
          Operation.mul,
          Operation.div,
        ];
        op = ops[rng.randInt(0, 3)];
      }
    }
    Question q;
    switch (op) {
      case Operation.add:
        q = generateAddQuestion(
          grade: grade,
          difficulty: difficulty,
          rng: rng,
          seed: seed,
        );
        break;
      case Operation.sub:
        q = generateSubQuestion(
          grade: grade,
          difficulty: difficulty,
          rng: rng,
          seed: seed,
        );
        break;
      case Operation.mul:
        q = generateMulQuestion(
          grade: grade,
          difficulty: difficulty,
          rng: rng,
          seed: seed,
        );
        break;
      case Operation.div:
        q = generateDivQuestion(
          grade: grade,
          difficulty: difficulty,
          rng: rng,
          seed: seed,
        );
        break;
      case Operation.mixed:
        q = generateMixedQuestion(
          grade: grade,
          difficulty: difficulty,
          rng: rng,
          seed: seed,
        );
        break;
    }

    if (grade >= 6 &&
        modifiers.allowMissingOperand &&
        rng.randInt(1, 100) <= 20) {
      q = makeMissingOperandQuestion(q, rng);
    }

    return q;
  }
}
