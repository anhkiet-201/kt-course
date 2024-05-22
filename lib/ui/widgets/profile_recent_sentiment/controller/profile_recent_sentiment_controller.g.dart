// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_recent_sentiment_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ProfileRecentSentimentController
    on _ProfileRecentSentimentControllerBase, Store {
  late final _$_sentimentsAtom = Atom(
      name: '_ProfileRecentSentimentControllerBase._sentiments',
      context: context);

  ObservableList<NativeSentiment<dynamic>> get sentiments {
    _$_sentimentsAtom.reportRead();
    return super._sentiments;
  }

  @override
  ObservableList<NativeSentiment<dynamic>> get _sentiments => sentiments;

  @override
  set _sentiments(ObservableList<NativeSentiment<dynamic>> value) {
    _$_sentimentsAtom.reportWrite(value, super._sentiments, () {
      super._sentiments = value;
    });
  }

  late final _$_initializeAsyncAction = AsyncAction(
      '_ProfileRecentSentimentControllerBase._initialize',
      context: context);

  @override
  Future<void> _initialize() {
    return _$_initializeAsyncAction.run(() => super._initialize());
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
