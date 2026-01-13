import 'package:flutter_test/flutter_test.dart';
import 'package:string_calculator_tdd/string_calculator.dart';

void main() {
  group('String Calculator', () {
    test('should return 0 for empty string', () {
      // Arrange
      final calculator = StringCalculator();

      // Act
      final result = calculator.add('');

      // Assert
      expect(result, 0);
    });
    test('should return the number itself for a single number', () {
      // Arrange
      final calculator = StringCalculator();

      // Act & Assert
      expect(calculator.add('1'), 1);
      expect(calculator.add('5'), 5);
      expect(calculator.add('42'), 42);
    });
  });
  test('should return sum of two comma-separated numbers', () {
    // Arrange
    final calculator = StringCalculator();

    // Act & Assert
    expect(calculator.add('1,2'), 3);
    expect(calculator.add('5,10'), 15);
  });
}
