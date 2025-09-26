// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sentiment_comments_widget_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SentimentCommentsWidgetController
    on _SentimentCommentsWidgetControllerBase, Store {
  late final _$_commentsAtom = Atom(
      name: '_SentimentCommentsWidgetControllerBase._comments',
      context: context);

  ObservableList<NativeSentimentComment<dynamic>> get comments {
    _$_commentsAtom.reportRead();
    return super._comments;
  }

  @override
  ObservableList<NativeSentimentComment<dynamic>> get _comments => comments;

  @override
  set _comments(ObservableList<NativeSentimentComment<dynamic>> value) {
    _$_commentsAtom.reportWrite(value, super._comments, () {
      super._comments = value;
    });
  }

  late final _$_isInitalizedAtom = Atom(
      name: '_SentimentCommentsWidgetControllerBase._isInitalized',
      context: context);

  bool get isInitalized {
    _$_isInitalizedAtom.reportRead();
    return super._isInitalized;
  }

  @override
  bool get _isInitalized => isInitalized;

  @override
  set _isInitalized(bool value) {
    _$_isInitalizedAtom.reportWrite(value, super._isInitalized, () {
      super._isInitalized = value;
    });
  }

  late final _$_hasContentAtom = Atom(
      name: '_SentimentCommentsWidgetControllerBase._hasContent',
      context: context);

  bool get hasContent {
    _$_hasContentAtom.reportRead();
    return super._hasContent;
  }

  @override
  bool get _hasContent => hasContent;

  @override
  set _hasContent(bool value) {
    _$_hasContentAtom.reportWrite(value, super._hasContent, () {
      super._hasContent = value;
    });
  }

  late final _$_initalizeAsyncAction = AsyncAction(
      '_SentimentCommentsWidgetControllerBase._initalize',
      context: context);

  @override
  Future<void> _initalize() {
    return _$_initalizeAsyncAction.run(() => super._initalize());
  }

  late final _$_handleDocsChangeAsyncAction = AsyncAction(
      '_SentimentCommentsWidgetControllerBase._handleDocsChange',
      context: context);

  @override
  Future<void> _handleDocsChange(
      List<DocumentChange<SentimentComment>> docChanges) {
    return _$_handleDocsChangeAsyncAction
        .run(() => super._handleDocsChange(docChanges));
  }

  late final _$addCommentAsyncAction = AsyncAction(
      '_SentimentCommentsWidgetControllerBase.addComment',
      context: context);

  @override
  Future<void> addComment() {
    return _$addCommentAsyncAction.run(() => super.addComment());
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
