class WeightConverter {
  static double convert(double value, String fromUnit, String toUnit) {
    double kilograms = _toKilograms(value, fromUnit);
    return _fromKilograms(kilograms, toUnit);
  }

  static double _toKilograms(double value, String unit) {
    switch (unit) {
      case 'Milligrams': return value / 1000000;
      case 'Grams': return value / 1000;
      case 'Kilograms': return value;
      case 'Ounces': return value * 0.0283495;
      case 'Pounds': return value * 0.453592;
      case 'Stone': return value * 6.35029;
      default: return value;
    }
  }

  static double _fromKilograms(double kilograms, String unit) {
    switch (unit) {
      case 'Milligrams': return kilograms * 1000000;
      case 'Grams': return kilograms * 1000;
      case 'Kilograms': return kilograms;
      case 'Ounces': return kilograms / 0.0283495;
      case 'Pounds': return kilograms / 0.453592;
      case 'Stone': return kilograms / 6.35029;
      default: return kilograms;
    }
  }

  static List<String> get units => [
    'Milligrams', 'Grams', 'Kilograms',
    'Ounces', 'Pounds', 'Stone',
  ];
}