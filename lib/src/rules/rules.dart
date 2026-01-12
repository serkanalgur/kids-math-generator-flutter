import '../models.dart';

class GradeRange {
  final int min;
  final int max;

  const GradeRange(this.min, this.max);
}

GradeRange getNumberRangeForGrade(int grade) {
  switch (grade) {
    case 1:
      return const GradeRange(0, 20);
    case 2:
      return const GradeRange(0, 100);
    case 3:
      return const GradeRange(0, 100);
    case 4:
      return const GradeRange(0, 1000);
    case 5:
      return const GradeRange(0, 10000);
    case 6:
      return const GradeRange(0, 100000);
    default:
      return const GradeRange(0, 100);
  }
}

class DifficultyModifiers {
  final double scale;
  final bool allowCarry;
  final bool allowRemainder;
  final bool allowMissingOperand;
  final bool allowMixed;

  const DifficultyModifiers({
    required this.scale,
    required this.allowCarry,
    required this.allowRemainder,
    required this.allowMissingOperand,
    required this.allowMixed,
  });
}

DifficultyModifiers getDifficultyModifiers(Difficulty difficulty) {
  switch (difficulty) {
    case Difficulty.easy:
      return const DifficultyModifiers(
        scale: 0.2,
        allowCarry: false,
        allowRemainder: false,
        allowMissingOperand: false,
        allowMixed: false,
      );
    case Difficulty.medium:
      return const DifficultyModifiers(
        scale: 0.5,
        allowCarry: true,
        allowRemainder: false,
        allowMissingOperand: false,
        allowMixed: false,
      );
    case Difficulty.hard:
      return const DifficultyModifiers(
        scale: 0.85,
        allowCarry: true,
        allowRemainder: true,
        allowMissingOperand: true,
        allowMixed: true,
      );
    case Difficulty.veryHard:
      return const DifficultyModifiers(
        scale: 1.0,
        allowCarry: true,
        allowRemainder: true,
        allowMissingOperand: true,
        allowMixed: true,
      );
  }
}
