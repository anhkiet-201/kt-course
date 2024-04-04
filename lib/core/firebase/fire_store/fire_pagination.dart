import 'package:cloud_firestore/cloud_firestore.dart';

class FirePagination<T, DATA> {
  final QueryDocumentSnapshot<T>? cursor;
  final List<DATA> data;

  const FirePagination({
    required this.cursor,
    required this.data,
  });
}
