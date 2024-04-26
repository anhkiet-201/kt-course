// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'tags_input_controller.g.dart';

class TagsInputController = _TagsInputControllerBase with _$TagsInputController;

abstract class _TagsInputControllerBase extends BaseController with Store {
  final TextEditingController tagsController = TextEditingController();

  @readonly
  ObservableSet<String> _tags = ObservableSet();

  List<String> get values => _tags.toList();

  _TagsInputControllerBase({List<String> initTags = const []}) {
    _initialize(initTags);
  }

  @action
  _initialize(List<String> initTags) {
    _tags.addAll(initTags);
    _listenInutChange();
  }

  @action
  void _listenInutChange() {
    tagsController.addListener(_onInputChnage);
  }

  @action
  void _onInputChnage() {
    final value = tagsController.value.text;
    if (value.contains(' ') || value.contains(',')) {
      final parsedValue = value
          .trim()
          .split(' ')
          .expand((element) => element.split(','))
          .skipWhile((value) => value.isEmpty);
      if (parsedValue.isNotEmpty) {
        _tags.addAll(parsedValue);
      }
      tagsController.clear();
    }
  }

  @action
  void removeTag(String tag) {
    _tags.remove(tag);
  }

  @action
  void clear() {
    _tags.clear();
  }

  @override
  FutureOr onDispose() {
    tagsController.dispose();
  }
}
