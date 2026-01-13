# string_calculator_tdd
A simple number calculator built using Test-Driven Development. Takes a string of numbers and returns their sum.

## What it does
```dart
add("")           → 0
add("1")          → 1
add("1,5")      → 6
add("1\n2,3")     → 6
add("//;\n1;2")   → 3
add("1,-2,3,-7")     → throws exception
```

## Running tests
```bash
flutter test
```

## How I built this

I followed strict TDD : write a failing test, make it pass, refactor, commit. Each feature got its own test first, then the minimal code to make it work.

The commit history shows the progression:
1. Setup
2. Empty string returns 0
3. Single number
4. Two numbers
5. Multiple numbers
6. Newline delimiter
7. Custom delimiter
8. Negative number validation
9. Documentation

## Features

- Handles empty strings
- Sums any amount of numbers
- Supports comma and newline delimiters
- Custom delimiters with `//[delimiter]\n` format
- Rejects negative numbers with clear error messages

## Why I made certain choices

**Simple loops over fancy code**: A `for` loop is boring but everyone understands it immediately. I could've used `reduce` or `fold`, but readable beats clever.

**Normalize delimiters first**: Replace everything with commas, then split once. Less complex than handling multiple delimiters everywhere.

**Validate all negatives at once**: The requirement asks for all of them in the error message, so I collect them before throwing.

**Extract methods**: When `add()` got past 10 lines, I pulled out delimiter extraction and validation. Each method does one thing.

## Project structure
```
lib/string_calculator.dart        # The calculator
test/string_calculator_test.dart  # 7 test cases
example/main.dart                 # Usage examples
```

## Setup
```bash
git clone https://github.com/deepak-devflutter/string_calculator_tdd_flutter.git
flutter pub get
flutter test
```

