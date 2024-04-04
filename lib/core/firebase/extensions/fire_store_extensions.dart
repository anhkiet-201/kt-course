import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kt_course/core/firebase/extensions/firebase_call.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';
import 'package:kt_course/core/logger/logger.dart';

extension FirestoreExtension<T extends Object?> on DocumentReference<T> {
  Future<T?> get getOne async {
    try {
      final snapshot = await get();
      return snapshot.data();
    } catch (e) {
      log.e(e);
      return null;
    }
  }

  Future<void> add(dynamic data) async {
    try {
      await update(data);
    } catch (_) {
      log.d('Data not exists!');
      await set(data);
    }
  }
}

extension FirestoreExtensionList<T extends Object?> on CollectionReference<T> {
  Future<List<E>> getList<E>(
    E Function(T data) converter, {
    int limit = 20,
  }) async {
    try {
      final snapshot = await get();
      return snapshot.docs.map((e) => converter(e.data())).toList();
    } catch (e) {
      log.e(e);
      rethrow;
    }
  }

  Future<FirePagination<T, E>> getPagination<E>({
    int limit = 20,
    QueryDocumentSnapshot<T>? cursor,
    required E Function(T element) converter,
  }) async {
    try {
      final snapshot = await paginationCall<T, E>(
        ref: this,
        converter: converter,
        cursor: cursor,
        limit: limit,
      );
      return snapshot;
    } catch (e) {
      log.e(e);
      rethrow;
    }
  }
}
