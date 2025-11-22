class LengthConverter {
  static double convert(double value, String fromUnit, String toUnit) {
    double meters = _toMeters(value, fromUnit);
    return _fromMeters(meters, toUnit);
  }

  static double _toMeters(double value, String unit) {
    switch (unit) {
      case 'Millimeters': return value / 1000;
      case 'Centimeters': return value / 100;
      case 'Meters': return value;
      case 'Kilometers': return value * 1000;
      case 'Inches': return value * 0.0254;
      case 'Feet': return value * 0.3048;
      case 'Yards': return value * 0.9144;
      case 'Miles': return value * 1609.34;
      default: return value;
    }
  }

  static double _fromMeters(double meters, String unit) {
    switch (unit) {
      case 'Millimeters': return meters * 1000;
      case 'Centimeters': return meters * 100;
      case 'Meters': return meters;
      case 'Kilometers': return meters / 1000;
      case 'Inches': return meters / 0.0254;
      case 'Feet': return meters / 0.3048;
      case 'Yards': return meters / 0.9144;
      case 'Miles': return meters / 1609.34;
      default: return meters;
    }
  }

  static List<String> get units => [
    'Millimeters', 'Centimeters', 'Meters', 'Kilometers',
    'Inches', 'Feet', 'Yards', 'Miles',
  ];
}