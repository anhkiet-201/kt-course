// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edit_profile_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$EditProfileController on _EditProfileControllerBase, Store {
  Computed<bool>? _$isValidComputed;

  @override
  bool get isValid => (_$isValidComputed ??= Computed<bool>(() => super.isValid,
          name: '_EditProfileControllerBase.isValid'))
      .value;

  late final _$_isLoadingAtom =
      Atom(name: '_EditProfileControllerBase._isLoading', context: context);

  bool get isLoading {
    _$_isLoadingAtom.reportRead();
    return super._isLoading;
  }

  @override
  bool get _isLoading => isLoading;

  @override
  set _isLoading(bool value) {
    _$_isLoadingAtom.reportWrite(value, super._isLoading, () {
      super._isLoading = value;
    });
  }

  late final _$_isPickedFileAtom =
      Atom(name: '_EditProfileControllerBase._isPickedFile', context: context);

  bool get isPickedFile {
    _$_isPickedFileAtom.reportRead();
    return super._isPickedFile;
  }

  @override
  bool get _isPickedFile => isPickedFile;

  @override
  set _isPickedFile(bool value) {
    _$_isPickedFileAtom.reportWrite(value, super._isPickedFile, () {
      super._isPickedFile = value;
    });
  }

  late final _$_urlAtom =
      Atom(name: '_EditProfileControllerBase._url', context: context);

  String get url {
    _$_urlAtom.reportRead();
    return super._url;
  }

  @override
  String get _url => url;

  @override
  set _url(String value) {
    _$_urlAtom.reportWrite(value, super._url, () {
      super._url = value;
    });
  }

  late final _$_filedHasChangeAtom = Atom(
      name: '_EditProfileControllerBase._filedHasChange', context: context);

  bool get filedHasChange {
    _$_filedHasChangeAtom.reportRead();
    return super._filedHasChange;
  }

  @override
  bool get _filedHasChange => filedHasChange;

  @override
  set _filedHasChange(bool value) {
    _$_filedHasChangeAtom.reportWrite(value, super._filedHasChange, () {
      super._filedHasChange = value;
    });
  }

  late final _$_changeGenderAtom =
      Atom(name: '_EditProfileControllerBase._changeGender', context: context);

  Gender? get changeGender {
    _$_changeGenderAtom.reportRead();
    return super._changeGender;
  }

  @override
  Gender? get _changeGender => changeGender;

  bool __changeGenderIsInitialized = false;

  @override
  set _changeGender(Gender? value) {
    _$_changeGenderAtom.reportWrite(
        value, __changeGenderIsInitialized ? super._changeGender : null, () {
      super._changeGender = value;
      __changeGenderIsInitialized = true;
    });
  }

  late final _$pickFileAsyncAction =
      AsyncAction('_EditProfileControllerBase.pickFile', context: context);

  @override
  Future<void> pickFile() {
    return _$pickFileAsyncAction.run(() => super.pickFile());
  }

  late final _$submitAsyncAction =
      AsyncAction('_EditProfileControllerBase.submit', context: context);

  @override
  Future<void> submit() {
    return _$submitAsyncAction.run(() => super.submit());
  }

  late final _$_EditProfileControllerBaseActionController =
      ActionController(name: '_EditProfileControllerBase', context: context);

  @override
  void _listenNameField() {
    final _$actionInfo = _$_EditProfileControllerBaseActionController
        .startAction(name: '_EditProfileControllerBase._listenNameField');
    try {
      return super._listenNameField();
    } finally {
      _$_EditProfileControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearPickedImage() {
    final _$actionInfo = _$_EditProfileControllerBaseActionController
        .startAction(name: '_EditProfileControllerBase.clearPickedImage');
    try {
      return super.clearPickedImage();
    } finally {
      _$_EditProfileControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _onUploadComplete(String url, String token) {
    final _$actionInfo = _$_EditProfileControllerBaseActionController
        .startAction(name: '_EditProfileControllerBase._onUploadComplete');
    try {
      return super._onUploadComplete(url, token);
    } finally {
      _$_EditProfileControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void selectGender(Gender gender) {
    final _$actionInfo = _$_EditProfileControllerBaseActionController
        .startAction(name: '_EditProfileControllerBase.selectGender');
    try {
      return super.selectGender(gender);
    } finally {
      _$_EditProfileControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isValid: ${isValid}
    ''';
  }
}
