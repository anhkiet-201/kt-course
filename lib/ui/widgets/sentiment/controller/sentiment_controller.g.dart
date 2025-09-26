// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sentiment_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SentimentController on _SentimentControllerBase, Store {
  Computed<bool>? _$isReactedComputed;

  @override
  bool get isReacted =>
      (_$isReactedComputed ??= Computed<bool>(() => super.isReacted,
              name: '_SentimentControllerBase.isReacted'))
          .value;

  late final _$reactionAtom =
      Atom(name: '_SentimentControllerBase.reaction', context: context);

  @override
  SentimentReaction? get reaction {
    _$reactionAtom.reportRead();
    return super.reaction;
  }

  @override
  set reaction(SentimentReaction? value) {
    _$reactionAtom.reportWrite(value, super.reaction, () {
      super.reaction = value;
    });
  }

  late final _$_reactionCountAtom =
      Atom(name: '_SentimentControllerBase._reactionCount', context: context);

  int get reactionCount {
    _$_reactionCountAtom.reportRead();
    return super._reactionCount;
  }

  @override
  int get _reactionCount => reactionCount;

  bool __reactionCountIsInitialized = false;

  @override
  set _reactionCount(int value) {
    _$_reactionCountAtom.reportWrite(
        value, __reactionCountIsInitialized ? super._reactionCount : null, () {
      super._reactionCount = value;
      __reactionCountIsInitialized = true;
    });
  }

  late final _$_commentCountAtom =
      Atom(name: '_SentimentControllerBase._commentCount', context: context);

  int get commentCount {
    _$_commentCountAtom.reportRead();
    return super._commentCount;
  }

  @override
  int get _commentCount => commentCount;

  bool __commentCountIsInitialized = false;

  @override
  set _commentCount(int value) {
    _$_commentCountAtom.reportWrite(
        value, __commentCountIsInitialized ? super._commentCount : null, () {
      super._commentCount = value;
      __commentCountIsInitialized = true;
    });
  }

  late final _$addReactionAsyncAction =
      AsyncAction('_SentimentControllerBase.addReaction', context: context);

  @override
  Future<void> addReaction() {
    return _$addReactionAsyncAction.run(() => super.addReaction());
  }

  late final _$openCommentAsyncAction =
      AsyncAction('_SentimentControllerBase.openComment', context: context);

  @override
  Future<void> openComment() {
    return _$openCommentAsyncAction.run(() => super.openComment());
  }

  late final _$removeReactionAsyncAction =
      AsyncAction('_SentimentControllerBase.removeReaction', context: context);

  @override
  Future<void> removeReaction() {
    return _$removeReactionAsyncAction.run(() => super.removeReaction());
  }

  @override
  String toString() {
    return '''
reaction: ${reaction},
isReacted: ${isReacted}
    ''';
  }
}
