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
    test('should return sum of two comma-separated numbers', () {
      // Arrange
      final calculator = StringCalculator();

      // Act & Assert
      expect(calculator.add('1,2'), 3);
      expect(calculator.add('5,10'), 15);
    });
    test('should return sum of multiple comma-separated numbers', () {
      // Arrange
      final calculator = StringCalculator();

      // Act & Assert
      expect(calculator.add('1,2,3'), 6);
      expect(calculator.add('1,2,3,4,5'), 15);
      expect(calculator.add('10,20,30,40'), 100);
    });
    test('should handle newline as delimiter', () {
      // Arrange
      final calculator = StringCalculator();

      // Act & Assert
      expect(calculator.add('1\n2,3'), 6);
      expect(calculator.add('1\n2\n3'), 6);
    });
    test('should support custom delimiter', () {
      // Arrange
      final calculator = StringCalculator();

      // Act & Assert
      expect(calculator.add('//;\n1;2'), 3);
      expect(calculator.add('//|\n1|2|3'), 6);
      expect(calculator.add('//sep\n2sep3'), 5);
    });
    test('should throw exception for negative numbers', () {
      // Arrange
      final calculator = StringCalculator();

      // Act & Assert
      expect(
            () => calculator.add('1,-2,3'),
        throwsA(
          predicate((e) =>
          e.toString().contains('negatives not allowed') &&
              e.toString().contains('-2')
          ),
        ),
      );

      expect(
            () => calculator.add('-1,-2,3,-4'),
        throwsA(
          predicate((e) =>
          e.toString().contains('negatives not allowed') &&
              e.toString().contains('-1') &&
              e.toString().contains('-2') &&
              e.toString().contains('-4')
          ),
        ),
      );
    });
  });

}
