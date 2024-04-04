import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:kt_course/core/base/exception/api_error.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';
import 'package:kt_course/core/logger/logger.dart';

Future<T> call<T>(Future<T> Function() function) async =>
    Future.microtask(() => function())
        .onError((FirebaseException error, stackTrace) {
      throw APIError(messages: [error.message ?? 'Something is wrong!']);
    });

Future<FirePagination<T>> paginationCall<T>({
  required CollectionReference<T> ref,
  int limit = 20,
  QueryDocumentSnapshot<T>? cursor,
}) async {
  QueryDocumentSnapshot<T>? newCursor;
  final query = cursor != null ? ref.startAfterDocument(cursor) : ref;
  final snapshot = await query.limit(limit).get();
  try {
    newCursor = snapshot.docs[snapshot.size - 1];
  } on RangeError catch (_) {
    log.i('No more data');
    newCursor = null;
  }
  return FirePagination<T>(
    cursor: newCursor,
    data: snapshot.docs,
  );
}
