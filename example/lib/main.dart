import 'package:flutter/material.dart';
import 'package:kids_math_generator/kids_math_generator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Question? _currentQuestion;
  int _grade = 1;
  Difficulty _difficulty = Difficulty.easy;
  Operation _operation = Operation.add;

  @override
  void initState() {
    super.initState();
    _generate();
  }

  void _generate() {
    setState(() {
      _currentQuestion = KidsMathGenerator.generateQuestion(
        grade: _grade,
        difficulty: _difficulty,
        operation: _operation,
      );
    });
  }

  @override
  Widget build(BuildContext builderContext) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Kids Math Generator Example')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_currentQuestion != null) ...[
                Text(
                  _currentQuestion!.text,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Answer: ${_currentQuestion!.answer}',
                  style: const TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ],
              const SizedBox(height: 40),
              DropdownButton<int>(
                value: _grade,
                items: [1, 2, 3, 4, 5, 6]
                    .map(
                      (e) =>
                          DropdownMenuItem(value: e, child: Text('Grade $e')),
                    )
                    .toList(),
                onChanged: (v) => setState(() {
                  _grade = v!;
                  _generate();
                }),
              ),
              DropdownButton<Difficulty>(
                value: _difficulty,
                items: Difficulty.values
                    .map((e) => DropdownMenuItem(value: e, child: Text(e.name)))
                    .toList(),
                onChanged: (v) => setState(() {
                  _difficulty = v!;
                  _generate();
                }),
              ),
              DropdownButton<Operation>(
                value: _operation,
                items: Operation.values
                    .map((e) => DropdownMenuItem(value: e, child: Text(e.name)))
                    .toList(),
                onChanged: (v) => setState(() {
                  _operation = v!;
                  _generate();
                }),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _generate,
                child: const Text('Generate New Question'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
