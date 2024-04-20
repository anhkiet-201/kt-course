import 'package:kt_course/core/firebase/extensions/firebase_call.dart';

class FirePagination<T> {
  final CursorType<T>? cursor;
  final List<T> data;

  const FirePagination({
    required this.cursor,
    required this.data,
  });
}

class FirePaginationNativeParse<T, C> {
  final CursorType<C>? cursor;
  final List<T> data;

  const FirePaginationNativeParse({
    required this.cursor,
    required this.data,
  });
}
