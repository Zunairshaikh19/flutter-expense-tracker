import 'package:intl/intl.dart';

final NumberFormat _currency = NumberFormat.currency(symbol: 'Rs ', decimalDigits: 0);

String formatMoney(double value) => _currency.format(value);

String formatDay(DateTime date) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(date.year, date.month, date.day);
  final diff = today.difference(day).inDays;
  if (diff == 0) return 'Today';
  if (diff == 1) return 'Yesterday';
  return DateFormat('EEE, d MMM').format(date);
}

String formatMonth(DateTime date) => DateFormat('MMMM yyyy').format(date);
