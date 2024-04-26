// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist_details_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PlaylistDetailsController on _PlaylistDetailsControllerBase, Store {
  late final _$_playlistAtom =
      Atom(name: '_PlaylistDetailsControllerBase._playlist', context: context);

  Playlist get playlist {
    _$_playlistAtom.reportRead();
    return super._playlist;
  }

  @override
  Playlist get _playlist => playlist;

  bool __playlistIsInitialized = false;

  @override
  set _playlist(Playlist value) {
    _$_playlistAtom.reportWrite(
        value, __playlistIsInitialized ? super._playlist : null, () {
      super._playlist = value;
      __playlistIsInitialized = true;
    });
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
