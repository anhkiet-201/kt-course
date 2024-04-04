import 'package:cloud_firestore/cloud_firestore.dart';

class FirePagination<T> {
  final QueryDocumentSnapshot<T>? cursor;
  final List<QueryDocumentSnapshot<T>> _data;

  const FirePagination({
    required this.cursor,
    required List<QueryDocumentSnapshot<T>> data,
  }) : _data = data;

  List<T> get data => _data.map((e) => e.data()).toList();
}
