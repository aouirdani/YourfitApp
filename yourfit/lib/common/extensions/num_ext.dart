import 'package:intl/intl.dart';

/// Extension methods for numbers
extension NumExt on num {
  /// Format number with commas (e.g., 1,234.56)
  String get formatted => NumberFormat('#,##0.##').format(this);
  
  /// Format as currency
  String currency({String symbol = '\$'}) => 
      '$symbol${NumberFormat('#,##0.00').format(this)}';
  
  /// Format as percentage
  String get percentage => '${(this * 100).toStringAsFixed(1)}%';
  
  /// Convert kilograms to pounds
  double get kgToLb => this * 2.20462;
  
  /// Convert pounds to kilograms
  double get lbToKg => this / 2.20462;
  
  /// Convert centimeters to inches
  double get cmToInch => this / 2.54;
  
  /// Convert inches to centimeters
  double get inchToCm => this * 2.54;
  
  /// Convert meters to feet
  double get mToFt => this * 3.28084;
  
  /// Convert feet to meters
  double get ftToM => this / 3.28084;
  
  /// Convert milliliters to ounces
  double get mlToOz => this * 0.033814;
  
  /// Convert ounces to milliliters
  double get ozToMl => this / 0.033814;
  
  /// Convert liters to gallons
  double get lToGal => this * 0.264172;
  
  /// Convert gallons to liters
  double get galToL => this / 0.264172;
  
  /// Round to specified decimal places
  double roundTo(int places) {
    final mod = 10.0 * places;
    return ((this * mod).round().toDouble() / mod);
  }
  
  /// Format as compact number (e.g., 1.2K, 3.4M)
  String get compact => NumberFormat.compact().format(this);
  
  /// Format duration in seconds to readable string
  String get durationFormatted {
    final duration = Duration(seconds: toInt());
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    
    if (hours > 0) {
      return '${hours}h ${minutes}m ${seconds}s';
    } else if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    } else {
      return '${seconds}s';
    }
  }
  
  /// Format duration in minutes to readable string
  String get minutesFormatted {
    final totalMinutes = toInt();
    final hours = totalMinutes ~/ 60;
    final minutes = totalMinutes % 60;
    
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else {
      return '${minutes}m';
    }
  }
  
  /// Check if number is within range
  bool inRange(num min, num max) => this >= min && this <= max;
  
  /// Clamp number to range
  num clampTo(num min, num max) {
    if (this < min) return min;
    if (this > max) return max;
    return this;
  }
  
  /// Convert to ordinal string (1st, 2nd, 3rd, etc.)
  String get ordinal {
    final n = toInt();
    if (n >= 11 && n <= 13) {
      return '${n}th';
    }
    switch (n % 10) {
      case 1:
        return '${n}st';
      case 2:
        return '${n}nd';
      case 3:
        return '${n}rd';
      default:
        return '${n}th';
    }
  }
  
  /// Format calories
  String get kcalFormatted => '${toStringAsFixed(0)} kcal';
  
  /// Format grams
  String get gramsFormatted => '${toStringAsFixed(1)}g';
  
  /// Format milliliters
  String get mlFormatted => '${toStringAsFixed(0)} ml';
  
  /// Format kilograms
  String get kgFormatted => '${toStringAsFixed(1)} kg';
  
  /// Format pounds
  String get lbFormatted => '${toStringAsFixed(1)} lb';
  
  /// Format centimeters
  String get cmFormatted => '${toStringAsFixed(1)} cm';
  
  /// Format inches
  String get inchFormatted => '${toStringAsFixed(1)}"';
  
  /// Format percentage (0-100 scale)
  String get percentFormatted => '${toStringAsFixed(1)}%';
}