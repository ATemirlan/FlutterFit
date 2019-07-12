import 'package:intl/intl.dart';

class Utils {
  static String readableDateFrom(DateTime date) {
    return DateFormat.yMMMM().format(date);
  }
}