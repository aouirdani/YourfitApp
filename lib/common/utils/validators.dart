class Validators {
	static String? notEmpty(String? value, {String field = 'Field'}) {
		if (value == null || value.trim().isEmpty) return field + ' is required';
		return null;
	}

	static String? email(String? value) {
		if (value == null || value.trim().isEmpty) return 'Email is required';
		final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
		if (!regex.hasMatch(value.trim())) return 'Enter a valid email';
		return null;
	}

	static String? password(String? value, {int min = 8}) {
		if (value == null || value.isEmpty) return 'Password is required';
		if (value.length < min) return 'Password must be at least ' + min.toString() + ' characters';
		return null;
	}

	static String? confirmPassword(String? value, String? original) {
		if (value == null || value.isEmpty) return 'Confirm your password';
		if (value != original) return 'Passwords do not match';
		return null;
	}

	static String? numberRange(num? value, {required num min, required num max, String field = 'Value'}) {
		if (value == null) return field + ' is required';
		if (value < min || value > max) return field + ' must be between ' + min.toString() + ' and ' + max.toString();
		return null;
	}
}