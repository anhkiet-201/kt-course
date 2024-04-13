// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_song_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$UploadSongController on _UploadSongControllerBase, Store {
  Computed<bool>? _$isValidComputed;

  @override
  bool get isValid => (_$isValidComputed ??= Computed<bool>(() => super.isValid,
          name: '_UploadSongControllerBase.isValid'))
      .value;

  late final _$_isLoadingAtom =
      Atom(name: '_UploadSongControllerBase._isLoading', context: context);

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

  late final _$_isPickedAudioAtom =
      Atom(name: '_UploadSongControllerBase._isPickedAudio', context: context);

  bool get isPickedAudio {
    _$_isPickedAudioAtom.reportRead();
    return super._isPickedAudio;
  }

  @override
  bool get _isPickedAudio => isPickedAudio;

  @override
  set _isPickedAudio(bool value) {
    _$_isPickedAudioAtom.reportWrite(value, super._isPickedAudio, () {
      super._isPickedAudio = value;
    });
  }

  late final _$_isPickedImageAtom =
      Atom(name: '_UploadSongControllerBase._isPickedImage', context: context);

  bool get isPickedImage {
    _$_isPickedImageAtom.reportRead();
    return super._isPickedImage;
  }

  @override
  bool get _isPickedImage => isPickedImage;

  @override
  set _isPickedImage(bool value) {
    _$_isPickedImageAtom.reportWrite(value, super._isPickedImage, () {
      super._isPickedImage = value;
    });
  }

  late final _$_isReadyAtom =
      Atom(name: '_UploadSongControllerBase._isReady', context: context);

  bool get isReady {
    _$_isReadyAtom.reportRead();
    return super._isReady;
  }

  @override
  bool get _isReady => isReady;

  @override
  set _isReady(bool value) {
    _$_isReadyAtom.reportWrite(value, super._isReady, () {
      super._isReady = value;
    });
  }

  late final _$_urlAtom =
      Atom(name: '_UploadSongControllerBase._url', context: context);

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

  late final _$_imageUrlAtom =
      Atom(name: '_UploadSongControllerBase._imageUrl', context: context);

  String? get imageUrl {
    _$_imageUrlAtom.reportRead();
    return super._imageUrl;
  }

  @override
  String? get _imageUrl => imageUrl;

  @override
  set _imageUrl(String? value) {
    _$_imageUrlAtom.reportWrite(value, super._imageUrl, () {
      super._imageUrl = value;
    });
  }

  late final _$_isValidNameAtom =
      Atom(name: '_UploadSongControllerBase._isValidName', context: context);

  @override
  bool get _isValidName {
    _$_isValidNameAtom.reportRead();
    return super._isValidName;
  }

  @override
  set _isValidName(bool value) {
    _$_isValidNameAtom.reportWrite(value, super._isValidName, () {
      super._isValidName = value;
    });
  }

  late final _$pickAudioAsyncAction =
      AsyncAction('_UploadSongControllerBase.pickAudio', context: context);

  @override
  Future<void> pickAudio() {
    return _$pickAudioAsyncAction.run(() => super.pickAudio());
  }

  late final _$pickImageAsyncAction =
      AsyncAction('_UploadSongControllerBase.pickImage', context: context);

  @override
  Future<void> pickImage() {
    return _$pickImageAsyncAction.run(() => super.pickImage());
  }

  late final _$submitAsyncAction =
      AsyncAction('_UploadSongControllerBase.submit', context: context);

  @override
  Future<void> submit() {
    return _$submitAsyncAction.run(() => super.submit());
  }

  late final _$_UploadSongControllerBaseActionController =
      ActionController(name: '_UploadSongControllerBase', context: context);

  @override
  dynamic _initialize() {
    final _$actionInfo = _$_UploadSongControllerBaseActionController
        .startAction(name: '_UploadSongControllerBase._initialize');
    try {
      return super._initialize();
    } finally {
      _$_UploadSongControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _listenNameField() {
    final _$actionInfo = _$_UploadSongControllerBaseActionController
        .startAction(name: '_UploadSongControllerBase._listenNameField');
    try {
      return super._listenNameField();
    } finally {
      _$_UploadSongControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearPickedAudio() {
    final _$actionInfo = _$_UploadSongControllerBaseActionController
        .startAction(name: '_UploadSongControllerBase.clearPickedAudio');
    try {
      return super.clearPickedAudio();
    } finally {
      _$_UploadSongControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearPickedImage() {
    final _$actionInfo = _$_UploadSongControllerBaseActionController
        .startAction(name: '_UploadSongControllerBase.clearPickedImage');
    try {
      return super.clearPickedImage();
    } finally {
      _$_UploadSongControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _onUploadComplete(String url, String token) {
    final _$actionInfo = _$_UploadSongControllerBaseActionController
        .startAction(name: '_UploadSongControllerBase._onUploadComplete');
    try {
      return super._onUploadComplete(url, token);
    } finally {
      _$_UploadSongControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isValid: ${isValid}
    ''';
  }
}
