import 'package:easy_localization/easy_localization.dart';

extension DateTimeExtensions on DateTime {
  String get dateFormat {
    return DateFormat('dd-MM-yyyy').format(this);
  }
}
