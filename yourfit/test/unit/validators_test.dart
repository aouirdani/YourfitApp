import 'package:flutter_test/flutter_test.dart';
import 'package:yourfit/common/utils/validators.dart';

void main() {
  group('Email Validation', () {
    test('should return null for valid email', () {
      expect(Validators.validateEmail('test@example.com'), isNull);
      expect(Validators.validateEmail('user.name@domain.co.uk'), isNull);
    });

    test('should return error for invalid email', () {
      expect(Validators.validateEmail(''), isNotNull);
      expect(Validators.validateEmail('invalid'), isNotNull);
      expect(Validators.validateEmail('test@'), isNotNull);
      expect(Validators.validateEmail('@example.com'), isNotNull);
    });
  });

  group('Password Validation', () {
    test('should return null for valid password', () {
      expect(Validators.validatePassword('Password123'), isNull);
      expect(Validators.validatePassword('StrongP@ss1'), isNull);
    });

    test('should return error for weak password', () {
      expect(Validators.validatePassword(''), isNotNull);
      expect(Validators.validatePassword('short'), isNotNull);
      expect(Validators.validatePassword('nouppercase1'), isNotNull);
      expect(Validators.validatePassword('NOLOWERCASE1'), isNotNull);
      expect(Validators.validatePassword('NoNumbers'), isNotNull);
    });
  });

  group('Name Validation', () {
    test('should return null for valid name', () {
      expect(Validators.validateName('John Doe'), isNull);
      expect(Validators.validateName("O'Brien"), isNull);
      expect(Validators.validateName('Mary-Jane'), isNull);
    });

    test('should return error for invalid name', () {
      expect(Validators.validateName(''), isNotNull);
      expect(Validators.validateName('A'), isNotNull);
      expect(Validators.validateName('123'), isNotNull);
      expect(Validators.validateName('Name@123'), isNotNull);
    });
  });

  group('Weight Validation', () {
    test('should return null for valid weight in kg', () {
      expect(Validators.validateWeight('70', isKg: true), isNull);
      expect(Validators.validateWeight('85.5', isKg: true), isNull);
    });

    test('should return error for invalid weight', () {
      expect(Validators.validateWeight('', isKg: true), isNotNull);
      expect(Validators.validateWeight('10', isKg: true), isNotNull);
      expect(Validators.validateWeight('500', isKg: true), isNotNull);
      expect(Validators.validateWeight('abc', isKg: true), isNotNull);
    });
  });

  group('Water Intake Validation', () {
    test('should return null for valid water intake', () {
      expect(Validators.validateWaterIntake('250'), isNull);
      expect(Validators.validateWaterIntake('1000'), isNull);
    });

    test('should return error for invalid water intake', () {
      expect(Validators.validateWaterIntake(''), isNotNull);
      expect(Validators.validateWaterIntake('10'), isNotNull);
      expect(Validators.validateWaterIntake('10000'), isNotNull);
    });
  });
}