import 'package:kt_course/core/firebase/extensions/firebase_call.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';
import 'package:kt_course/core/services/model/artist/artist.dart';
import 'package:kt_course/core/services/model/native_song/native_song.dart';
import 'package:kt_course/core/services/model/song/song.dart';
import 'package:kt_course/core/services/model/user/user.dart';

class NativeSearch {
  final FirePaginationNativeParse<NativeSong, Song>? _paginationSong;
  final FirePagination<Artist>? _paginationArtist;
  final FirePagination<User>? _paginationUser;

  List<NativeSong> get nativeSongs => _paginationSong?.data ?? [];
  List<Artist> get artists => _paginationArtist?.data ?? [];
  List<User> get users => _paginationUser?.data ?? [];
  Map<String, CursorType>? get nativeSearchCursor {
    final parsedCursors = <String, CursorType>{
      if (_paginationSong?.cursor != null) 'Song': _paginationSong!.cursor!,
      if (_paginationSong?.cursor != null) 'Artist': _paginationArtist!.cursor!,
      if (_paginationSong?.cursor != null) 'User': _paginationUser!.cursor!,
    };
    return parsedCursors.isEmpty ? null : parsedCursors;
  }

  const NativeSearch({
    required FirePaginationNativeParse<NativeSong, Song>? paginationSong,
    required FirePagination<Artist>? paginationArtist,
    required FirePagination<User>? paginationUser,
  })  : _paginationSong = paginationSong,
        _paginationArtist = paginationArtist,
        _paginationUser = paginationUser;
}
