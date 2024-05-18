import 'package:kt_course/core/model/artist/artist.dart';
import 'package:kt_course/core/model/user/user.dart';

abstract interface class NativeProfile<T> {
  final T data;
  const NativeProfile({required this.data});
}

class UserNativeProfile extends NativeProfile<User> {
  const UserNativeProfile({required super.data});
}

class ArtistNativeProfile extends NativeProfile<Artist> {
  const ArtistNativeProfile({required super.data});
}

class ErrorNativeProfile extends NativeProfile<User> {
  const ErrorNativeProfile(): super(
    data: const User(email: '', name: 'Error user', uuid: '')
  );
}
