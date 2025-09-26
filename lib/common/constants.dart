class Constants {
  static final emailRegex = RegExp(r'^[\w-]+(\.[\w-]+)*@[a-zA-Z0-9-]+(\.[a-zA-Z0-9-]+)*(\.[a-zA-Z]{2,})$');

  static final passwordRegex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*#?&])[A-Za-z\d@$!%*#?&]{8,15}$');

  static final linkRegx = RegExp(r'^((http|https)://)?([^\s]+\.[^\s]+)(\/[^\s]*)?$', caseSensitive: false);

  static const songDeepLinks = 'https://datn-578a6.firebaseapp.com/deeplinks/action?mode=openSong&songId=';
}