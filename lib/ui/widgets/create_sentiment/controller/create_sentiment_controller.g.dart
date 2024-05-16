// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_sentiment_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CreateSentimentController on _CreateSentimentControllerBase, Store {
  Computed<bool>? _$cancelableComputed;

  @override
  bool get cancelable =>
      (_$cancelableComputed ??= Computed<bool>(() => super.cancelable,
              name: '_CreateSentimentControllerBase.cancelable'))
          .value;

  late final _$_uploadImagesAtom = Atom(
      name: '_CreateSentimentControllerBase._uploadImages', context: context);

  ObservableList<UploadController> get uploadImages {
    _$_uploadImagesAtom.reportRead();
    return super._uploadImages;
  }

  @override
  ObservableList<UploadController> get _uploadImages => uploadImages;

  @override
  set _uploadImages(ObservableList<UploadController> value) {
    _$_uploadImagesAtom.reportWrite(value, super._uploadImages, () {
      super._uploadImages = value;
    });
  }

  late final _$_sentimentAtom =
      Atom(name: '_CreateSentimentControllerBase._sentiment', context: context);

  Sentiment get sentiment {
    _$_sentimentAtom.reportRead();
    return super._sentiment;
  }

  @override
  Sentiment get _sentiment => sentiment;

  bool __sentimentIsInitialized = false;

  @override
  set _sentiment(Sentiment value) {
    _$_sentimentAtom.reportWrite(
        value, __sentimentIsInitialized ? super._sentiment : null, () {
      super._sentiment = value;
      __sentimentIsInitialized = true;
    });
  }

  late final _$_imagesAtom =
      Atom(name: '_CreateSentimentControllerBase._images', context: context);

  ObservableList<String> get images {
    _$_imagesAtom.reportRead();
    return super._images;
  }

  @override
  ObservableList<String> get _images => images;

  @override
  set _images(ObservableList<String> value) {
    _$_imagesAtom.reportWrite(value, super._images, () {
      super._images = value;
    });
  }

  late final _$hasContentAtom =
      Atom(name: '_CreateSentimentControllerBase.hasContent', context: context);

  @override
  bool get hasContent {
    _$hasContentAtom.reportRead();
    return super.hasContent;
  }

  @override
  set hasContent(bool value) {
    _$hasContentAtom.reportWrite(value, super.hasContent, () {
      super.hasContent = value;
    });
  }

  late final _$_isLoadingAtom =
      Atom(name: '_CreateSentimentControllerBase._isLoading', context: context);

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

  late final _$_audioEditResultAtom = Atom(
      name: '_CreateSentimentControllerBase._audioEditResult',
      context: context);

  AudioEditResult? get audioEditResult {
    _$_audioEditResultAtom.reportRead();
    return super._audioEditResult;
  }

  @override
  AudioEditResult? get _audioEditResult => audioEditResult;

  @override
  set _audioEditResult(AudioEditResult? value) {
    _$_audioEditResultAtom.reportWrite(value, super._audioEditResult, () {
      super._audioEditResult = value;
    });
  }

  late final _$pickImagesAsyncAction = AsyncAction(
      '_CreateSentimentControllerBase.pickImages',
      context: context);

  @override
  Future<void> pickImages() {
    return _$pickImagesAsyncAction.run(() => super.pickImages());
  }

  late final _$openEditorAsyncAction = AsyncAction(
      '_CreateSentimentControllerBase.openEditor',
      context: context);

  @override
  Future<void> openEditor(
      {required NativeSong nativeSong, double start = 0, double end = 100}) {
    return _$openEditorAsyncAction.run(
        () => super.openEditor(nativeSong: nativeSong, start: start, end: end));
  }

  late final _$postAsyncAction =
      AsyncAction('_CreateSentimentControllerBase.post', context: context);

  @override
  Future<void> post() {
    return _$postAsyncAction.run(() => super.post());
  }

  late final _$_CreateSentimentControllerBaseActionController =
      ActionController(
          name: '_CreateSentimentControllerBase', context: context);

  @override
  dynamic _initialize() {
    final _$actionInfo = _$_CreateSentimentControllerBaseActionController
        .startAction(name: '_CreateSentimentControllerBase._initialize');
    try {
      return super._initialize();
    } finally {
      _$_CreateSentimentControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void removeImage(UploadController uploadController) {
    final _$actionInfo = _$_CreateSentimentControllerBaseActionController
        .startAction(name: '_CreateSentimentControllerBase.removeImage');
    try {
      return super.removeImage(uploadController);
    } finally {
      _$_CreateSentimentControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void removeSong() {
    final _$actionInfo = _$_CreateSentimentControllerBaseActionController
        .startAction(name: '_CreateSentimentControllerBase.removeSong');
    try {
      return super.removeSong();
    } finally {
      _$_CreateSentimentControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
hasContent: ${hasContent},
cancelable: ${cancelable}
    ''';
  }
}
