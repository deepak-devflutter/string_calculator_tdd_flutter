class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    final numberString = _extractNumbers(numbers);
    final delimiter = _extractDelimiter(numbers);

    final normalized = numberString
        .replaceAll(delimiter, ',')
        .replaceAll('\n', ',');

    return _calculateSum(normalized);
  }

  String _extractDelimiter(String numbers) {
    if (numbers.startsWith('//')) {
      final firstLine = numbers.split('\n')[0];
      return firstLine.substring(2);
    }
    return ',';
  }

  String _extractNumbers(String numbers) {
    if (numbers.startsWith('//')) {
      final parts = numbers.split('\n');
      return parts.sublist(1).join('\n');
    }
    return numbers;
  }

  int _calculateSum(String numbers) {
    final parts = numbers.split(',');
    final parsedNumbers = parts.map(int.parse).toList();

    _validateNoNegatives(parsedNumbers);

    int sum = 0;
    for (final number in parsedNumbers) {
      sum += number;
    }
    return sum;
  }

  void _validateNoNegatives(List<int> numbers) {
    final negatives = numbers.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception('negatives not allowed: ${negatives.join(', ')}');
    }
  }
}