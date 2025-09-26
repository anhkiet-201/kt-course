import 'package:kt_course/core/di/injector.dart';
import 'package:kt_course/core/reactive/storage_value/repository/storage_value_repository.dart';

mixin StorageValueRepositoryProvider {
  StorageValueRepository get storagevalueRepository => injector.get<StorageValueRepository>();
}