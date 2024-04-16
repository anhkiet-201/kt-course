import 'package:easy_localization/easy_localization.dart';

/// Returns the date formatted as 'dd-MM-yyyy'.
///
/// Example:
/// ```
/// DateTime date = DateTime.now();
/// print(date.dateFormat); // Output: '12-05-2023'
/// ```

extension DateTimeExtensions on DateTime {
  String get dateFormat {
    return DateFormat('dd-MM-yyyy').format(this);
  }
}
