import 'package:flutter_test/flutter_test.dart';
import 'package:testing_flutter/utils/validator.dart';

void main() {
  test('email validation should work properly', () {
    expect(Validator.isValidEmail('test@gmail.com'), true);
    expect(Validator.isValidEmail('invalid-email'), false);
  });
}