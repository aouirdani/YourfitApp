/// Validation helpers for forms
class Validators {
  Validators._();

  // Email validation
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email';
    }
    
    return null;
  }

  // Password validation
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    
    // Check for at least one uppercase letter
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter';
    }
    
    // Check for at least one lowercase letter
    if (!value.contains(RegExp(r'[a-z]'))) {
      return 'Password must contain at least one lowercase letter';
    }
    
    // Check for at least one digit
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number';
    }
    
    return null;
  }

  // Confirm password validation
  static String? validateConfirmPassword(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    
    if (value != password) {
      return 'Passwords do not match';
    }
    
    return null;
  }

  // Name validation
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }
    
    if (value.length < 2) {
      return 'Name must be at least 2 characters';
    }
    
    if (!RegExp(r"^[a-zA-Z\s'-]+$").hasMatch(value)) {
      return 'Name can only contain letters, spaces, hyphens, and apostrophes';
    }
    
    return null;
  }

  // Phone number validation (optional)
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Phone number is optional
    }
    
    // Remove all non-digit characters for validation
    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');
    
    if (digitsOnly.length < 10 || digitsOnly.length > 15) {
      return 'Please enter a valid phone number';
    }
    
    return null;
  }

  // Date of birth validation
  static String? validateDateOfBirth(DateTime? value) {
    if (value == null) {
      return 'Date of birth is required';
    }
    
    final now = DateTime.now();
    final age = now.year - value.year;
    
    if (age < 13) {
      return 'You must be at least 13 years old';
    }
    
    if (age > 120) {
      return 'Please enter a valid date of birth';
    }
    
    return null;
  }

  // Number range validation
  static String? validateNumberInRange(
    String? value, {
    required double min,
    required double max,
    required String fieldName,
    bool allowDecimal = true,
  }) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    
    final number = allowDecimal ? double.tryParse(value) : int.tryParse(value);
    
    if (number == null) {
      return 'Please enter a valid number';
    }
    
    if (number < min || number > max) {
      return '$fieldName must be between $min and $max';
    }
    
    return null;
  }

  // Weight validation (kg or lb)
  static String? validateWeight(String? value, {bool isKg = true}) {
    final unit = isKg ? 'kg' : 'lb';
    final min = isKg ? 20.0 : 44.0;
    final max = isKg ? 300.0 : 660.0;
    
    return validateNumberInRange(
      value,
      min: min,
      max: max,
      fieldName: 'Weight',
      allowDecimal: true,
    );
  }

  // Height validation (cm or inches)
  static String? validateHeight(String? value, {bool isCm = true}) {
    final unit = isCm ? 'cm' : 'inches';
    final min = isCm ? 100.0 : 39.0;
    final max = isCm ? 250.0 : 98.0;
    
    return validateNumberInRange(
      value,
      min: min,
      max: max,
      fieldName: 'Height',
      allowDecimal: true,
    );
  }

  // Water intake validation (ml)
  static String? validateWaterIntake(String? value) {
    return validateNumberInRange(
      value,
      min: 50,
      max: 5000,
      fieldName: 'Water amount',
      allowDecimal: false,
    );
  }

  // Calories validation
  static String? validateCalories(String? value) {
    return validateNumberInRange(
      value,
      min: 0,
      max: 10000,
      fieldName: 'Calories',
      allowDecimal: true,
    );
  }

  // Macros validation (grams)
  static String? validateMacros(String? value, String macroName) {
    return validateNumberInRange(
      value,
      min: 0,
      max: 1000,
      fieldName: macroName,
      allowDecimal: true,
    );
  }

  // Workout sets validation
  static String? validateSets(String? value) {
    return validateNumberInRange(
      value,
      min: 1,
      max: 20,
      fieldName: 'Sets',
      allowDecimal: false,
    );
  }

  // Workout reps validation
  static String? validateReps(String? value) {
    return validateNumberInRange(
      value,
      min: 1,
      max: 100,
      fieldName: 'Reps',
      allowDecimal: false,
    );
  }

  // Rest time validation (seconds)
  static String? validateRestTime(String? value) {
    return validateNumberInRange(
      value,
      min: 0,
      max: 600,
      fieldName: 'Rest time',
      allowDecimal: false,
    );
  }

  // Body fat percentage validation
  static String? validateBodyFatPercentage(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Optional field
    }
    
    return validateNumberInRange(
      value,
      min: 3,
      max: 60,
      fieldName: 'Body fat percentage',
      allowDecimal: true,
    );
  }

  // Required field validation
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  // Optional text validation (max length)
  static String? validateOptionalText(String? value, {int maxLength = 500}) {
    if (value == null || value.isEmpty) {
      return null; // Optional field
    }
    
    if (value.length > maxLength) {
      return 'Maximum $maxLength characters allowed';
    }
    
    return null;
  }
}