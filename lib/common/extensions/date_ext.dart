import 'package:intl/intl.dart';

extension DateTimeExt on DateTime {
	String yMd() => DateFormat('yyyy-MM-dd').format(this);
	String hm() => DateFormat('HH:mm').format(this);
	DateTime get startOfDay => DateTime(year, month, day);
	DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);
}