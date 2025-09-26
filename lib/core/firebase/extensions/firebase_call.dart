import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kt_course/core/base/exception/api_error.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';

Future<T> call<T>(Future<T> Function() function) async =>
    Future.microtask(() => function())
        .onError((FirebaseException error, stackTrace) {
      throw APIError(messages: [error.message ?? 'Something is wrong!']);
    });

typedef CursorType<T> = QueryDocumentSnapshot<T>;
Future<FirePagination<T>> paginationCall<T extends Object?>({
  required Query<T> ref,
  int? limit = 20,
  CursorType<T>? cursor,
}) async {
  CursorType<T>? newCursor = cursor;
  final queryBuilder = cursor != null ? ref.startAfterDocument(cursor) : ref;
  final query = limit != null ? queryBuilder.limit(limit) : queryBuilder;
  final snapshot = await query.get();
  if (limit == null || snapshot.size < limit) {
    newCursor = null;
  } else {
    newCursor = snapshot.docs[snapshot.size - 1];
  }
  return FirePagination(
    cursor: newCursor,
    data: snapshot.docs.map((e) => e.data()).toList(),
  );
}
