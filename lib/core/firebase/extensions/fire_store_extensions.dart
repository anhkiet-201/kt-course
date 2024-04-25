import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kt_course/core/firebase/extensions/firebase_call.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/services/model/subscription_plans/subscription_plans.dart';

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

  Future<void> add(T data) async {
    set(data, SetOptions(merge: true));
  }
}

extension FirestoreExtensionList<T extends Object?> on Query<T> {
  Future<List<T>> getList(SubscriptionPlans Function(dynamic data) param0, {
    int limit = 20,
  }) async {
    try {
      final snapshot = await get();
      return snapshot.docs.map((e) => e.data()).toList();
    } catch (e) {
      log.e(e);
      rethrow;
    }
  }

  Future<FirePagination<T>> getPagination(
      {int limit = 20, CursorType<T>? cursor}) async {
    try {
      final snapshot = await paginationCall<T>(
        ref: this,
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
