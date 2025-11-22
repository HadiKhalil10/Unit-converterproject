class TemperatureConverter {
  static double convert(double value, String fromUnit, String toUnit) {
    double celsius = _toCelsius(value, fromUnit);
    return _fromCelsius(celsius, toUnit);
  }

  static double _toCelsius(double value, String unit) {
    switch (unit) {
      case 'Celsius': return value;
      case 'Fahrenheit': return (value - 32) * 5/9;
      case 'Kelvin': return value - 273.15;
      default: return value;
    }
  }

  static double _fromCelsius(double celsius, String unit) {
    switch (unit) {
      case 'Celsius': return celsius;
      case 'Fahrenheit': return (celsius * 9/5) + 32;
      case 'Kelvin': return celsius + 273.15;
      default: return celsius;
    }
  }

  static List<String> get units => [
    'Celsius', 'Fahrenheit', 'Kelvin',
  ];
}