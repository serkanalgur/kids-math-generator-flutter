import 'package:flutter_test/flutter_test.dart';
import 'package:kids_math_generator/kids_math_generator.dart';

void main() {
  group('KidsMathGenerator', () {
    test('Seeded randomness produces same question', () {
      final q1 = KidsMathGenerator.generateQuestion(grade: 3, seed: 123);
      final q2 = KidsMathGenerator.generateQuestion(grade: 3, seed: 123);

      expect(q1.text, q2.text);
      expect(q1.answer, q2.answer);
      expect(q1.operands, q2.operands);
      expect(q1.seed, 123);
      expect(q2.seed, 123);
    });

    test('Different seeds produce different questions', () {
      final q1 = KidsMathGenerator.generateQuestion(grade: 3, seed: 123);
      final q2 = KidsMathGenerator.generateQuestion(grade: 3, seed: 456);

      expect(q1.text, isNot(equals(q2.text)));
    });

    test('Addition easy mode (no carry)', () {
      for (int i = 0; i < 100; i++) {
        final q = KidsMathGenerator.generateQuestion(
          grade: 1,
          operation: Operation.add,
          difficulty: Difficulty.easy,
        );
        final a = q.operands[0];
        final b = q.operands[1];
        expect((a % 10) + (b % 10), lessThan(10));
      }
    });

    test('Subtraction grade < 5 (no negative results)', () {
      for (int i = 0; i < 100; i++) {
        final q = KidsMathGenerator.generateQuestion(
          grade: 3,
          operation: Operation.sub,
        );
        expect(q.answer, isNonNegative);
      }
    });

    test('Division grade 3 (no remainders)', () {
      for (int i = 0; i < 100; i++) {
        final q = KidsMathGenerator.generateQuestion(
          grade: 3,
          operation: Operation.div,
        );
        expect(q.operands[0] % q.operands[1], 0);
      }
    });

    test('Multiplication grade 3 (1-10 tables)', () {
      for (int i = 0; i < 100; i++) {
        final q = KidsMathGenerator.generateQuestion(
          grade: 3,
          operation: Operation.mul,
        );
        expect(q.operands[0], inInclusiveRange(1, 10));
        expect(q.operands[1], inInclusiveRange(1, 10));
      }
    });
  });
}
