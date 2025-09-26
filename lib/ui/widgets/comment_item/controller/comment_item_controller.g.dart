// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_item_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CommentItemController on _CommentItemControllerBase, Store {
  Computed<bool>? _$_hasErrorComputed;

  @override
  bool get _hasError =>
      (_$_hasErrorComputed ??= Computed<bool>(() => super._hasError,
              name: '_CommentItemControllerBase._hasError'))
          .value;

  late final _$_isLoadingAtom =
      Atom(name: '_CommentItemControllerBase._isLoading', context: context);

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

  late final _$_nativeSentimentCommentAtom = Atom(
      name: '_CommentItemControllerBase._nativeSentimentComment',
      context: context);

  NativeSentimentComment<dynamic>? get nativeSentimentComment {
    _$_nativeSentimentCommentAtom.reportRead();
    return super._nativeSentimentComment;
  }

  @override
  NativeSentimentComment<dynamic>? get _nativeSentimentComment =>
      nativeSentimentComment;

  @override
  set _nativeSentimentComment(NativeSentimentComment<dynamic>? value) {
    _$_nativeSentimentCommentAtom
        .reportWrite(value, super._nativeSentimentComment, () {
      super._nativeSentimentComment = value;
    });
  }

  late final _$_initalizeAsyncAction =
      AsyncAction('_CommentItemControllerBase._initalize', context: context);

  @override
  Future<void> _initalize() {
    return _$_initalizeAsyncAction.run(() => super._initalize());
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
