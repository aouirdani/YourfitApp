import 'package:intl/intl.dart';

/// Extension methods for DateTime
extension DateTimeExt on DateTime {
  /// Format date as "Jan 15, 2024"
  String get formatted => DateFormat('MMM d, y').format(this);
  
  /// Format date as "Monday, January 15, 2024"
  String get formattedLong => DateFormat('EEEE, MMMM d, y').format(this);
  
  /// Format date as "01/15/24"
  String get formattedShort => DateFormat('MM/dd/yy').format(this);
  
  /// Format date as "2024-01-15"
  String get formattedISO => DateFormat('yyyy-MM-dd').format(this);
  
  /// Format time as "2:30 PM"
  String get formattedTime => DateFormat('h:mm a').format(this);
  
  /// Format time as "14:30"
  String get formattedTime24 => DateFormat('HH:mm').format(this);
  
  /// Format as relative time (e.g., "2 hours ago", "in 3 days")
  String get relative {
    final now = DateTime.now();
    final difference = now.difference(this);
    
    if (difference.isNegative) {
      // Future date
      final futureDiff = this.difference(now);
      if (futureDiff.inDays > 0) {
        return 'in ${futureDiff.inDays} ${futureDiff.inDays == 1 ? 'day' : 'days'}';
      } else if (futureDiff.inHours > 0) {
        return 'in ${futureDiff.inHours} ${futureDiff.inHours == 1 ? 'hour' : 'hours'}';
      } else if (futureDiff.inMinutes > 0) {
        return 'in ${futureDiff.inMinutes} ${futureDiff.inMinutes == 1 ? 'minute' : 'minutes'}';
      } else {
        return 'in a moment';
      }
    } else {
      // Past date
      if (difference.inDays > 365) {
        final years = (difference.inDays / 365).floor();
        return '$years ${years == 1 ? 'year' : 'years'} ago';
      } else if (difference.inDays > 30) {
        final months = (difference.inDays / 30).floor();
        return '$months ${months == 1 ? 'month' : 'months'} ago';
      } else if (difference.inDays > 0) {
        return '${difference.inDays} ${difference.inDays == 1 ? 'day' : 'days'} ago';
      } else if (difference.inHours > 0) {
        return '${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'} ago';
      } else if (difference.inMinutes > 0) {
        return '${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'} ago';
      } else {
        return 'just now';
      }
    }
  }
  
  /// Check if date is today
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
  
  /// Check if date is yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year && 
           month == yesterday.month && 
           day == yesterday.day;
  }
  
  /// Check if date is tomorrow
  bool get isTomorrow {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year && 
           month == tomorrow.month && 
           day == tomorrow.day;
  }
  
  /// Check if date is in the current week
  bool get isThisWeek {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));
    return isAfter(startOfWeek.subtract(const Duration(days: 1))) && 
           isBefore(endOfWeek.add(const Duration(days: 1)));
  }
  
  /// Get start of day (00:00:00)
  DateTime get startOfDay => DateTime(year, month, day);
  
  /// Get end of day (23:59:59)
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59);
  
  /// Get age from date of birth
  int get age {
    final now = DateTime.now();
    int age = now.year - year;
    if (now.month < month || (now.month == month && now.day < day)) {
      age--;
    }
    return age;
  }
  
  /// Get day of week as string
  String get dayName => DateFormat('EEEE').format(this);
  
  /// Get month name
  String get monthName => DateFormat('MMMM').format(this);
  
  /// Check if date is in the past
  bool get isPast => isBefore(DateTime.now());
  
  /// Check if date is in the future
  bool get isFuture => isAfter(DateTime.now());
}