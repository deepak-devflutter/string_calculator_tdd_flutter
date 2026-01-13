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
  });
}