// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ApiController on _ApiControllerBase, Store {
  late final _$_playListAtom =
      Atom(name: '_ApiControllerBase._playList', context: context);

  List<PlayList> get playList {
    _$_playListAtom.reportRead();
    return super._playList;
  }

  @override
  List<PlayList> get _playList => playList;

  @override
  set _playList(List<PlayList> value) {
    _$_playListAtom.reportWrite(value, super._playList, () {
      super._playList = value;
    });
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
