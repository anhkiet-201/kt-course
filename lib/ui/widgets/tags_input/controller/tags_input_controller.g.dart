// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tags_input_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$TagsInputController on _TagsInputControllerBase, Store {
  late final _$_tagsAtom =
      Atom(name: '_TagsInputControllerBase._tags', context: context);

  ObservableSet<String> get tags {
    _$_tagsAtom.reportRead();
    return super._tags;
  }

  @override
  ObservableSet<String> get _tags => tags;

  @override
  set _tags(ObservableSet<String> value) {
    _$_tagsAtom.reportWrite(value, super._tags, () {
      super._tags = value;
    });
  }

  late final _$_TagsInputControllerBaseActionController =
      ActionController(name: '_TagsInputControllerBase', context: context);

  @override
  dynamic _initialize(List<String> initTags) {
    final _$actionInfo = _$_TagsInputControllerBaseActionController.startAction(
        name: '_TagsInputControllerBase._initialize');
    try {
      return super._initialize(initTags);
    } finally {
      _$_TagsInputControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _listenInutChange() {
    final _$actionInfo = _$_TagsInputControllerBaseActionController.startAction(
        name: '_TagsInputControllerBase._listenInutChange');
    try {
      return super._listenInutChange();
    } finally {
      _$_TagsInputControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _onInputChnage() {
    final _$actionInfo = _$_TagsInputControllerBaseActionController.startAction(
        name: '_TagsInputControllerBase._onInputChnage');
    try {
      return super._onInputChnage();
    } finally {
      _$_TagsInputControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void removeTag(String tag) {
    final _$actionInfo = _$_TagsInputControllerBaseActionController.startAction(
        name: '_TagsInputControllerBase.removeTag');
    try {
      return super.removeTag(tag);
    } finally {
      _$_TagsInputControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clear() {
    final _$actionInfo = _$_TagsInputControllerBaseActionController.startAction(
        name: '_TagsInputControllerBase.clear');
    try {
      return super.clear();
    } finally {
      _$_TagsInputControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
