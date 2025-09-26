// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kt_course/core/data/local/local_storage_key_predefined.dart';
import 'package:kt_course/core/reactive/storage_value/controller/storage_value.dart';
import 'package:kt_course/global/settings/setting_options/language_options.dart';
import 'package:kt_course/global/settings/setting_options/theme_mode_options.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'settings_controller.g.dart';

class SettingsController = _SettingsControllerBase with _$SettingsController;

abstract class _SettingsControllerBase extends BaseController with Store {
  final StorageValue<ThemeModeSettingOptions> themeMode = StorageValue(
      key: LocalStorageKeyPredefined.themeMode,
      initValue: ThemeModeSettingOptions.system);

  final StorageValue<LanguageSettingOptions> language= StorageValue(
      key: LocalStorageKeyPredefined.language,
      initValue: LanguageSettingOptions.system);

  @override
  FutureOr onDispose() {}
}
