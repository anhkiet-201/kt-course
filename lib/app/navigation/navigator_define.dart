import 'dart:async';

import 'package:flutter/widgets.dart' as material;
import 'package:kt_course/core/di/injector.dart';
import 'package:kt_course/core/model/native_song/native_song.dart';
import 'package:kt_course/core/model/playable/playable_list.dart';
import 'package:kt_course/core/model/sentiment/sentiment.dart';
import 'package:kt_course/core/model/sentiment_comment/sentiment_comment.dart';
import 'package:kt_course/core/navigation/navigator.dart';
import 'package:kt_course/core/model/song/song.dart';
import 'package:kt_course/core/reactive/storage_value/controller/storage_value.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/ui/pages/account/account_page.dart';
import 'package:kt_course/ui/pages/account/controller/account_controller.dart';
import 'package:kt_course/ui/pages/artist_access/artist_access_page.dart';
import 'package:kt_course/ui/pages/artist_access/controller/artist_access_controller.dart';
import 'package:kt_course/ui/pages/home/controller/home_controller.dart';
import 'package:kt_course/ui/pages/home/home_page.dart';
import 'package:kt_course/ui/pages/manage_uploaded_songs/controller/manage_uploaded_songs_controller.dart';
import 'package:kt_course/ui/pages/manage_uploaded_songs/manage_uploaded_songs_page.dart';
import 'package:kt_course/ui/pages/music_player/controller/music_player_controller.dart';
import 'package:kt_course/ui/pages/music_player/music_player_page.dart';
import 'package:kt_course/ui/pages/onboarding/controller/onboarding_controller.dart';
import 'package:kt_course/ui/pages/onboarding/onboarding_page.dart';
import 'package:kt_course/ui/pages/profile/controller/profile_controller.dart';
import 'package:kt_course/ui/pages/profile/profile_page.dart';
import 'package:kt_course/ui/pages/settings/settings_page.dart';
import 'package:kt_course/ui/widgets/add_to_play_list/add_to_play_list.dart';
import 'package:kt_course/ui/widgets/add_to_play_list/controller/add_to_play_list_controller.dart';
import 'package:kt_course/ui/widgets/artist_register/artist_register.dart';
import 'package:kt_course/ui/widgets/artist_register/controller/artist_register_controller.dart';
import 'package:kt_course/ui/widgets/audio_editor/audio_editor.dart';
import 'package:kt_course/ui/widgets/audio_editor/controller/audio_editor_controller.dart';
import 'package:kt_course/ui/widgets/confirm_delete_song/confirm_delete_song.dart';
import 'package:kt_course/ui/widgets/confirm_delete_song/controller/confirm_delete_song_controller.dart';
import 'package:kt_course/ui/widgets/create_playlist/controller/create_playlist_controller.dart';
import 'package:kt_course/ui/widgets/create_playlist/create_playlist.dart';
import 'package:kt_course/ui/widgets/create_sentiment/controller/create_sentiment_controller.dart';
import 'package:kt_course/ui/widgets/create_sentiment/create_sentiment.dart';
import 'package:kt_course/ui/widgets/custom_video_player/controller/custom_video_player_controller.dart';
import 'package:kt_course/ui/widgets/custom_video_player/custom_video_player_full_screen.dart';
import 'package:kt_course/ui/widgets/edit_profile/controller/edit_profile_controller.dart';
import 'package:kt_course/ui/widgets/edit_profile/edit_profile.dart';
import 'package:kt_course/ui/widgets/follow_view/controller/follow_view_controller.dart';
import 'package:kt_course/ui/widgets/follow_view/follow_view.dart';
import 'package:kt_course/ui/widgets/input_email_reset/controller/input_email_reset_controller.dart';
import 'package:kt_course/ui/widgets/input_email_reset/input_email_reset.dart';
import 'package:kt_course/ui/widgets/notifications/controller/notifications_controller.dart';
import 'package:kt_course/ui/widgets/notifications/notifications.dart';
import 'package:kt_course/ui/widgets/playlist_details/controller/playlist_details_controller.dart';
import 'package:kt_course/ui/widgets/playlist_details/playlist_details.dart';
import 'package:kt_course/ui/widgets/report_song/controller/report_song_controller.dart';
import 'package:kt_course/ui/widgets/report_song/report_song.dart';
import 'package:kt_course/ui/widgets/reset_password/controller/reset_password_controller.dart';
import 'package:kt_course/ui/widgets/reset_password/reset_password.dart';
import 'package:kt_course/ui/widgets/sentiment_comments_widget/controller/sentiment_comments_widget_controller.dart';
import 'package:kt_course/ui/widgets/sentiment_comments_widget/sentiment_comments_widgets.dart';
import 'package:kt_course/ui/widgets/settings/bottom_sheet/controller/setting_options_sheet_controller.dart';
import 'package:kt_course/ui/widgets/settings/bottom_sheet/setting_options_sheet.dart';
import 'package:kt_course/ui/widgets/settings/bottom_sheet/settings_options_sheet_item.dart';
import 'package:kt_course/ui/widgets/sign_in/controller/sign_in_controller.dart';
import 'package:kt_course/ui/widgets/sign_in/sign_in.dart';
import 'package:kt_course/ui/widgets/sign_up/controller/sign_up_controller.dart';
import 'package:kt_course/ui/widgets/sign_up/sign_up.dart';
import 'package:kt_course/ui/widgets/song_picker/controller/song_picker_controller.dart';
import 'package:kt_course/ui/widgets/song_picker/song_picker.dart';
import 'package:kt_course/ui/widgets/upload_song/controller/upload_song_controller.dart';
import 'package:kt_course/ui/widgets/upload_song/upload_song.dart';
import 'package:provider/provider.dart';

// Creating an instance of the NavigationDefine class and assigning it to the variable nav
final nav = NavigationDefine();

// Defining the NavigationDefine class
class NavigationDefine with AuthControllerProvider {
  // Creating a final variable to hold the Navigator instance obtained from the dependency injector
  final _navigator = injector.get<Navigator>();

  // Method to show a snack bar, with optional message and error parameters
  showSnackBar({String? message, dynamic error}) =>
      _navigator.showSnackBar(message: message, error: error);

  showConfirm(material.Widget page) => _navigator.showConfirmSheet(page);

  Future<T?>? showDialog<T>(material.Widget content) =>
      _navigator.showCustomDialog<T>(content: content);

  pop({Object? result}) {
    return _navigator.pop(result: result);
  }

  toOnBoading() {
    _navigator.push(
      Provider(
        create: (_) => OnboardingController(),
        child: const OnboardingPage(),
      ),
      type: PushType.replaceAll,
    );
  }

  toHome() {
    _navigator.push(
      Provider(
        create: (_) => HomeController(),
        child: const HomePage(),
      ),
      type: PushType.replaceAll,
    );
  }

  Future<T?>? toSignUp<T>() async {
    return _navigator.push(
      Provider(
        create: (_) => SignUpController(),
        child: const SignUp(),
      ),
    );
  }

  Future<T?>? toSignIn<T>() async {
    return _navigator.showBottomSheet(
        Provider(
          create: (_) => SignInController(),
          child: const SignIn(),
        ),
        title: 'login');
  }

  toResetPassword({
    required String oobCode,
    required String apiKey,
    String? lang,
  }) {
    _navigator.showBottomSheet(
      Provider(
        create: (_) => ResetPasswordController(
          oobCode: oobCode,
          apiKey: apiKey,
        ),
        child: const ResetPassword(),
      ),
    );
  }

  toSendEmailReset() {
    _navigator.showBottomSheet(
        Provider(
          create: (_) => InputEmailResetController(),
          child: const InputEmailReset(),
        ),
        title: 'forget_password');
  }

  toArtistRegister() {
    _navigator.showBottomSheet(
      Provider(
        create: (_) => ArtistRegisterController(),
        child: ArtistRegister(),
      ),
      title: 'artist_register',
    );
  }

  toArtistAccess() {
    _navigator.push(
      Provider(
        create: (_) => ArtistAccessController(),
        child: const ArtistAccessPage(),
      ),
    );
  }

  toSettings() {
    _navigator.push(const SettingsPage(),
        animationType: NavigatorAnimationType.fade);
  }

  toUploadMusic({Song? song}) {
    _navigator.showBottomSheet(
      Provider(
        create: (_) => UploadSongController(previousSong: song),
        child: const UploadSong(),
        dispose: (_, controller) => controller.onDispose(),
      ),
      title: song == null ? 'upload_song' : 'update_song',
    );
  }

  toSettingOptionsSelectSheet<T>(
      {required StorageValue<T> storageValue,
      required List<SettingOptionsSelectSheetItem> items,
      Function(T)? onChangeCallBack,
      String? title}) {
    _navigator.showConfirmSheet(Provider(
      create: (_) => SettingOptionsSheetController<T>(
          storageValue: storageValue,
          items: items,
          onChangeCallBack: onChangeCallBack),
      child: SettingOptionsSelectSheet<T>(),
    ));
  }

  enterVideoPlayerFullScreenMode(CustomVideoPlayerController controller) {
    _navigator.push(CustomVideoPlayerFullScreen(controller));
  }

  toMusicPlayer() {
    _navigator.push(
      Provider(
        create: (_) => MusicPlayerController(),
        child: const MusicPlayerPage(),
        dispose: (_, controller) => controller.onDispose(),
      ),
    );
  }

  toProfile({Profile profile = const CurrentUserProfile()}) {
    _navigator.push(Provider(
      create: (_) => ProfileController(profile: profile),
      child: const ProfilePage(),
    ));
  }

  toEditProfile() {
    _navigator.showBottomSheet(
      Provider(
        create: (_) => EditProfileController(),
        child: const EditProfile(),
      ),
      title: 'edit_profile',
    );
  }

  toManageUploadedSongs() {
    _navigator.push(Provider(
      create: (_) => ManageUploadedSongsController(),
      child: const ManageUploadedSongsPage(),
    ));
  }

  Future<T?>? toConfirmDeleteSongSheet<T>({
    required Song song,
  }) {
    return _navigator.showBottomSheet<T>(
        Provider(
          create: (_) => ConfirmDeleteSongController(song: song),
          child: const ConfirmDeleteSong(),
        ),
        title: 'confirm_to_delete');
  }

  toPlaylistDetails({required PlayableList playableList, int? typeIndex}) {
    _navigator.push(
      Provider(
        create: (_) => PlaylistDetailsController(playableList: playableList),
        child: PlaylistDetails(
          typeIndex: typeIndex,
        ),
        dispose: (_, controller) => controller.onDispose(),
      ),
    );
  }

  toAccount() {
    _navigator.showBottomSheet(Provider(
      create: (_) => AccountController(),
      child: const AccountPage(),
    ));
  }

  toCreatePlaylist() {
    _navigator.showBottomSheet(
        Provider(
          create: (_) => CreatePlaylistController(),
          child: const CreatePlaylist(),
        ),
        title: 'create_new_playlist');
  }

  toAddToPlayList({required String songId}) {
    _navigator.showBottomSheet(
        Provider(
          create: (_) => AddToPlayListController(songId),
          child: const AddToPlayList(),
        ),
        title: 'add_to_playlist');
  }

  toFollowView({required String id, required FollowViewType type}) {
    _navigator.showBottomSheet(
        Provider(
          create: (_) => FollowViewController(id: id, type: type),
          child: const FollowView(),
        ),
        title: type.title);
  }

  toNotifications() {
    _navigator.showBottomSheet(
        Provider(
          create: (_) => NotificationsController(),
          child: const SNotifications(),
        ),
        title: 'notifications');
  }

  toCreateSentiment() {
    _navigator.showBottomSheet(
      Provider(
        create: (_) => CreateSentimentController(),
        child: const CreateSentiment(),
        dispose: (_, controller) => controller.onDispose(),
      ),
      title: 'create_new_sentiment',
    );
  }

  Future<AudioEditResult?>? toAudioEditor({
    required AudioEditSource source,
    double start = 0,
    double end = 100,
  }) async {
    final ctrl = AudioEditorController(
      source: source,
      start: start,
      end: end,
    );
    await _navigator.showBottomSheet<AudioEditResult>(
      Provider(
        create: (_) => ctrl,
        child: const AudioEditor(),
        dispose: (_, controller) => controller.onDispose(),
      ),
      title: 'edit_audio',
    );
    return ctrl.result;
  }

  Future<NativeSong?>? toSongPicker() async {
    final controller = SongPickerController();
    await _navigator.showBottomSheet<Song>(
      Provider(
        create: (_) => controller,
        child: const SongPicker(),
        dispose: (_, controller) => controller.onDispose(),
      ),
      title: 'choose_a_song',
    );
    return controller.pickedSong;
  }

  Future<int> toSentimentComments({required Sentiment sentiment, SentimentComment? replyComment,}) async {
    final ctrl = SentimentCommentsWidgetController(sentiment: sentiment, replyComment: replyComment,);
    await _navigator.showBottomSheet(
      Provider(
        create: (context) => ctrl,
        child: const SentimentCommentsWidget(),
      ),
      title: 'comments'
    );
    return ctrl.totalComents;
  }

  toReport(String songId) {
    _navigator.showBottomSheet(
      Provider(
        create: (_) => ReportSongController(songId: songId),
        child: const ReportSong(),
        dispose: (_, controller) => controller.onDispose(),
      ),
      title:  'add_report'
    );
  }
}
