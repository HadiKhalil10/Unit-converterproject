import 'package:flutter/material.dart';
import 'dart:math';
import 'converters/length_converter.dart';
import 'converters/weight_converter.dart';
import 'converters/temperature_converter.dart';

class ConversionQuiz extends StatefulWidget {
  const ConversionQuiz({super.key});

  @override
  State<ConversionQuiz> createState() => _ConversionQuizState();
}

class _ConversionQuizState extends State<ConversionQuiz> {
  final List<String> _categories = ['Length', 'Weight', 'Temperature'];
  String _currentCategory = 'Length';
  String _fromUnit = 'Meters';
  String _toUnit = 'Feet';
  double _questionValue = 0;
  double _correctAnswer = 0;
  int _score = 0;
  int _totalQuestions = 0;
  final TextEditingController _answerController = TextEditingController();
  String _feedback = '';

  @override
  void initState() {
    super.initState();
    _generateQuestion();
  }

  void _generateQuestion() {
    final random = Random();

    // Random category
    _currentCategory = _categories[random.nextInt(_categories.length)];

    // Get units for the selected category
    List<String> units = _getUnitsForCategory(_currentCategory);
    _fromUnit = units[random.nextInt(units.length)];

    // Ensure toUnit is different from fromUnit
    do {
      _toUnit = units[random.nextInt(units.length)];
    } while (_toUnit == _fromUnit);

    // Random value between 1 and 100
    _questionValue = (random.nextDouble() * 99 + 1).roundToDouble();

    // Calculate correct answer
    _correctAnswer = _calculateConversion(_questionValue, _fromUnit, _toUnit);

    _answerController.clear();
    _feedback = '';

    setState(() {});
  }

  List<String> _getUnitsForCategory(String category) {
    switch (category) {
      case 'Length': return LengthConverter.units;
      case 'Weight': return WeightConverter.units;
      case 'Temperature': return TemperatureConverter.units;
      default: return LengthConverter.units;
    }
  }

  double _calculateConversion(double value, String fromUnit, String toUnit) {
    switch (_currentCategory) {
      case 'Length':
        return LengthConverter.convert(value, fromUnit, toUnit);
      case 'Weight':
        return WeightConverter.convert(value, fromUnit, toUnit);
      case 'Temperature':
        return TemperatureConverter.convert(value, fromUnit, toUnit);
      default:
        return value;
    }
  }

  void _checkAnswer() {
    if (_answerController.text.isEmpty) return;

    _totalQuestions++;
    final userAnswer = double.tryParse(_answerController.text) ?? 0;

    // Round both user answer and correct answer to 2 decimals
    final roundedUserAnswer = double.parse(userAnswer.toStringAsFixed(2));
    final roundedCorrectAnswer = double.parse(_correctAnswer.toStringAsFixed(2));

    if (roundedUserAnswer == roundedCorrectAnswer) {
      _score++;
      _feedback = '✅ Correct! Well done!';
    } else {
      _feedback = '❌ Incorrect. The answer was ${roundedCorrectAnswer.toStringAsFixed(2)}';
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Conversion Quiz',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 16),

            // Question
            Text(
              'Convert ${_questionValue.toStringAsFixed(1)} $_fromUnit to $_toUnit',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 16),

            // Answer Input
            TextField(
              controller: _answerController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Your Answer',
                hintText: 'Enter the converted value',
              ),
            ),
            const SizedBox(height: 16),

            // Feedback
            if (_feedback.isNotEmpty)
              Text(
                _feedback,
                style: TextStyle(
                  color: _feedback.contains('✅') ? Colors.green : Colors.red,
                  fontWeight: FontWeight.w500,
                ),
              ),
            const SizedBox(height: 16),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _checkAnswer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade700,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Check Answer'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _generateQuestion,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Next Question'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Score
            Text(
              'Score: $_score/$_totalQuestions',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}