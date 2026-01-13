import 'package:string_calculator_tdd/string_calculator.dart';

void main() {
  final calculator = StringCalculator();
  //return 0 for empty string
  print(calculator.add('')); // 0
  //return the number itself for a single number
  print(calculator.add('1')); // 1
  //return sum of multiple comma-separated numbers
  print(calculator.add('1,5')); // 6
  //handle newline as delimiter
  print(calculator.add('1\n2,3')); // 6
  //handle custom delimiter
  print(calculator.add('//;\n1;2')); // 3
  //throw exception for negative numbers
  try {
    calculator.add('1,-2,3,-7');
  } catch (e) {
    print(e); // Exception: negatives not allowed: -2,-7
  }
}
