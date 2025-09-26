import 'package:kt_course/core/data/local/hive_storage/local_storage.dart';
import 'package:kt_course/core/data/local/hive_storage/local_storage_provider.dart';
import 'package:kt_course/core/reactive/storage_value/repository/storage_value_repository.dart';

class StorageValueRepositoryImpl with LocalStorageProvider implements StorageValueRepository {
  @override
  T? get<T>(LocalStorageKey<T> key) {
    return localStorage.get(key);
  }

  @override
  Future<void> save<T>(LocalStorageKey<T> key, T? value) {
    if(value == null) {
      return localStorage.delete(key);
    }
    return localStorage.put(key, value);
  }
}