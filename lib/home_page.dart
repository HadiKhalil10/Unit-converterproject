import 'package:flutter/material.dart';
import 'converters/length_converter.dart';
import 'converters/weight_converter.dart';
import 'converters/temperature_converter.dart';
import 'conversion_quiz.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> categories = ['Length', 'Weight', 'Temperature'];
  String selectedCategory = 'Length';
  String fromUnit = 'Meters';
  String toUnit = 'Feet';
  double inputValue = 0;
  double resultValue = 0;
  final TextEditingController inputController = TextEditingController();

  @override
  void initState() {
    super.initState();
    inputController.addListener(_convertUnits);
  }

  @override
  void dispose() {
    inputController.dispose();
    super.dispose();
  }

  void _convertUnits() {
    if (inputController.text.isEmpty) {
      setState(() {
        resultValue = 0;
      });
      return;
    }

    try {
      double value = double.parse(inputController.text);
      setState(() {
        inputValue = value;
        switch (selectedCategory) {
          case 'Length':
            resultValue = LengthConverter.convert(value, fromUnit, toUnit);
            break;
          case 'Weight':
            resultValue = WeightConverter.convert(value, fromUnit, toUnit);
            break;
          case 'Temperature':
            resultValue = TemperatureConverter.convert(value, fromUnit, toUnit);
            break;
        }
      });
    } catch (e) {
      setState(() {
        resultValue = 0;
      });
    }
  }

  List<String> getCurrentUnits() {
    switch (selectedCategory) {
      case 'Length': return LengthConverter.units;
      case 'Weight': return WeightConverter.units;
      case 'Temperature': return TemperatureConverter.units;
      default: return LengthConverter.units;
    }
  }

  void _resetUnits() {
    final units = getCurrentUnits();
    setState(() {
      fromUnit = units[0];
      toUnit = units[1];
    });
    _convertUnits();
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Length':
        return Icons.straighten;
      case 'Weight':
        return Icons.fitness_center;
      case 'Temperature':
        return Icons.thermostat;
      default:
        return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.autorenew, color: Colors.white),
            SizedBox(width: 10),
            Text('Unit Converter + Quiz'),
          ],
        ),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left Side - Unit Converter (60% width)
            Expanded(
              flex: 6,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Category Selection
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Conversion Type',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            DropdownButton<String>(
                              value: selectedCategory,
                              isExpanded: true,
                              items: categories.map((String category) {
                                return DropdownMenuItem<String>(
                                  value: category,
                                  child: Row(
                                    children: [
                                      Icon(_getCategoryIcon(category), size: 20),
                                      const SizedBox(width: 10),
                                      Text(category),
                                    ],
                                  ),
                                );
                              }).toList(),
                              onChanged: (String? newValue) {
                                if (newValue != null) {
                                  setState(() {
                                    selectedCategory = newValue;
                                    _resetUnits();
                                  });
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Input Section
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Convert From',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: TextField(
                                    controller: inputController,
                                    keyboardType: TextInputType.number,
                                    decoration: const InputDecoration(
                                      border: OutlineInputBorder(),
                                      hintText: 'Enter value',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  flex: 3,
                                  child: DropdownButton<String>(
                                    value: fromUnit,
                                    isExpanded: true,
                                    items: getCurrentUnits().map((String unit) {
                                      return DropdownMenuItem<String>(
                                        value: unit,
                                        child: Text(unit),
                                      );
                                    }).toList(),
                                    onChanged: (String? newValue) {
                                      if (newValue != null) {
                                        setState(() {
                                          fromUnit = newValue;
                                          _convertUnits();
                                        });
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Output Section
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Convert To',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(resultValue.toStringAsFixed(4)),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  flex: 3,
                                  child: DropdownButton<String>(
                                    value: toUnit,
                                    isExpanded: true,
                                    items: getCurrentUnits().map((String unit) {
                                      return DropdownMenuItem<String>(
                                        value: unit,
                                        child: Text(unit),
                                      );
                                    }).toList(),
                                    onChanged: (String? newValue) {
                                      if (newValue != null) {
                                        setState(() {
                                          toUnit = newValue;
                                          _convertUnits();
                                        });
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Result Display
                    Card(
                      color: Colors.blue.shade50,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Text(
                              '$inputValue $fromUnit =',
                              style: const TextStyle(fontSize: 16),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${resultValue.toStringAsFixed(4)} $toUnit',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 20),

            // Right Side - Quiz (40% width)
            Expanded(
              flex: 4,
              child: ConversionQuiz(),
            ),
          ],
        ),
      ),
    );
  }
}