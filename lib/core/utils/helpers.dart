import 'package:intl/intl.dart';

class Helpers {
  static String formatNumber(int number) {
    return NumberFormat.compact().format(number);
  }

  static String formatDate(DateTime date) {
    return DateFormat('yyyy-MM-dd | HH:mm:ss').format(date);
  }

  static String formatCurrency(double amount) {
    return NumberFormat.currency(symbol: '\$').format(amount);
  }
}
