// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kt_course/core/reactive/storage_value/controller/storage_value.dart';
import 'package:kt_course/ui/widgets/settings/bottom_sheet/settings_options_sheet_item.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'setting_options_sheet_controller.g.dart';

class SettingOptionsSheetController<T> = _SettingOptionsSheetControllerBase<T>
    with _$SettingOptionsSheetController;

abstract class _SettingOptionsSheetControllerBase<T> extends BaseController
    with Store {
  final StorageValue<T> storageValue;

  final List<SettingOptionsSelectSheetItem> items;

  final Function(T)? onChangeCallBack;

  _SettingOptionsSheetControllerBase(
      {required this.storageValue, required this.items, this.onChangeCallBack});

  @action
  onChangeValue(SettingOptionsSelectSheetItem item) async {
    await storageValue.updateValue(item.value);
    onChangeCallBack?.call(storageValue.value);
  }

  @override
  FutureOr onDispose() {}
}
