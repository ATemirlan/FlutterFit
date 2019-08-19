import 'package:intl/intl.dart';

enum DeviceType {
  small, big
}

class Utils {
  static String readableDateFrom(DateTime date) {
    return DateFormat.yMMMM().format(date);
  }

  static bool isSmall(double height) {
    return height <= 667;
  }

  static String enumToString(String enumValue) {
    return enumValue.split('.').last;
  }
}