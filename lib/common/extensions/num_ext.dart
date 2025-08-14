import 'dart:math' as math;
import 'package:intl/intl.dart';

extension NumExt on num {
	num roundTo(int decimals) {
		final num mod = math.pow(10, decimals).toDouble();
		return (this * mod).round() / mod;
	}

	String formatCompact() => NumberFormat.compact().format(this);
	String asFixed(int digits) => toStringAsFixed(digits);
}