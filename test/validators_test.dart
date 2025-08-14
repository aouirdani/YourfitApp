import 'package:flutter_test/flutter_test.dart';
import 'package:yourfit/common/utils/validators.dart';

void main() {
	test('email validator', () {
		expect(Validators.email('test@example.com'), isNull);
		expect(Validators.email('bad'), isNotNull);
	});

	test('password validator', () {
		expect(Validators.password('12345678'), isNull);
		expect(Validators.password('123'), isNotNull);
	});

	test('confirm password', () {
		expect(Validators.confirmPassword('a', 'a'), isNull);
		expect(Validators.confirmPassword('a', 'b'), isNotNull);
	});
}