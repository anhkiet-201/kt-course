// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:kt_course/core/data/local/hive_storage/local_storage.dart';
import 'package:kt_course/core/reactive/storage_value/storage_value_repository_provider.dart';
import 'package:kt_course/global/settings/setting_options/abstract_setting_options.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'storage_value.g.dart';

class StorageValue<T> = _StorageValueBase<T> with _$StorageValue;

abstract class _StorageValueBase<T> extends BaseController
    with Store, StorageValueRepositoryProvider {
  final LocalStorageKey<T> key;

  @observable
  T _value;

  @computed
  T get value => _value;

  @action
  Future<void> updateValue(T? newValue) async {
    final previousValue = _value;
    try {
      if (newValue is AbstractSettingOptions) {
        await storagevalueRepository.save(key, newValue.rawValue);
      } else {
        await storagevalueRepository.save(key, newValue);
      }
      _value = newValue ?? _initValue;
    } catch (error, stackTrace) {
      debugPrintStack(
          label: 'Setting update value error!', stackTrace: stackTrace);
      _value = previousValue;
    }
  }

  final T _initValue;
  T get initValue => _initValue;

  _StorageValueBase({required this.key, required T initValue})
      : _value = initValue,
        _initValue = initValue {
    if (initValue is AbstractSettingOptions) {
      final rawValue =
          storagevalueRepository.get<dynamic>(key) ?? initValue.rawValue;
      _value = initValue.fromRawValue(rawValue) as T;
    } else {
      _value = storagevalueRepository.get(key) ?? initValue;
    }
  }

  @override
  FutureOr onDispose() {}
}
