enum Operation { add, sub, mul, div, mixed }

enum Difficulty { easy, medium, hard, veryHard }

class Question {
  final String text;
  final int answer;
  final Operation operation;
  final List<int> operands;
  final int grade;
  final Difficulty difficulty;
  final int? seed;

  Question({
    required this.text,
    required this.answer,
    required this.operation,
    required this.operands,
    required this.grade,
    required this.difficulty,
    this.seed,
  });

  @override
  String toString() {
    return 'Question(text: $text, answer: $answer, operation: $operation, operands: $operands, grade: $grade, difficulty: $difficulty)';
  }
}
