import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kt_course/core/base/exception/api_error.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';

Future<T> call<T>(Future<T> Function() function) async =>
    Future.microtask(() => function())
        .onError((FirebaseException error, stackTrace) {
      throw APIError(messages: [error.message ?? 'Something is wrong!']);
    });

typedef CursorType = QueryDocumentSnapshot<Map<String, dynamic>>;
Future<FirePagination<E>> paginationCall<E>({
  required Query<Map<String, dynamic>> ref,
  required E Function(Map<String, dynamic> element) converter,
  int limit = 20,
  CursorType? cursor,
}) async {
  CursorType? newCursor = cursor;
  final query = cursor != null ? ref.startAfterDocument(cursor) : ref;
  final snapshot = await query.limit(limit).get();
  if (snapshot.size < limit) {
    newCursor = null;
  } else {
    newCursor = snapshot.docs[snapshot.size - 1];
  }
  return FirePagination(
    cursor: newCursor,
    data: snapshot.docs.map((e) => converter(e.data())).toList(),
  );
}
