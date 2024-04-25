import 'package:cloud_firestore/cloud_firestore.dart';

class FirePagination<T> {
  final QueryDocumentSnapshot<Map<String, dynamic>>? cursor;
  final List<T> data;

  const FirePagination({
    required this.cursor,
    required this.data,
  });
}
