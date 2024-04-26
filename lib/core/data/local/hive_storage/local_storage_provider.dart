import 'package:kt_course/core/data/local/hive_storage/local_storage.dart';
import 'package:kt_course/core/di/injector.dart';

mixin LocalStorageProvider {
  LocalStorage get localStorage => injector.get();
}