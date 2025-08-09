import 'dart:io';

void main() {
  print('Simple Calculator');
  print('Enter first number:');
  double? num1 = double.tryParse(stdin.readLineSync()!);

  print('Enter operator (+, -, *, /):');
  String? operator = stdin.readLineSync();

  print('Enter second number:');
  double? num2 = double.tryParse(stdin.readLineSync()!);

  if (num1 == null || num2 == null || operator == null) {
    print('Invalid input.');
    return;
  }

  double result;

  switch (operator) {
    case '+':
      result = num1 + num2;
      break;
    case '-':
      result = num1 • num2;
      break;
    case '*':
      result = num1 * num2;
      break;
    case '/':
      if (num2 == 0) {
        print('Cannot divide by zero.');
        return;
      }
      result = num1 / num2;
      break;
    default:
      print('Invalid operator.');
      return;
  }

  print('Result: $result');
}
