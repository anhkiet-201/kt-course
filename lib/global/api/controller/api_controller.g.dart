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

  late final _$_notificationsAtom =
      Atom(name: '_ApiControllerBase._notifications', context: context);

  ObservableList<Notification> get notifications {
    _$_notificationsAtom.reportRead();
    return super._notifications;
  }

  @override
  ObservableList<Notification> get _notifications => notifications;

  @override
  set _notifications(ObservableList<Notification> value) {
    _$_notificationsAtom.reportWrite(value, super._notifications, () {
      super._notifications = value;
    });
  }

  late final _$_totalNewNotificationsAtom =
      Atom(name: '_ApiControllerBase._totalNewNotifications', context: context);

  int get totalNewNotifications {
    _$_totalNewNotificationsAtom.reportRead();
    return super._totalNewNotifications;
  }

  @override
  int get _totalNewNotifications => totalNewNotifications;

  @override
  set _totalNewNotifications(int value) {
    _$_totalNewNotificationsAtom
        .reportWrite(value, super._totalNewNotifications, () {
      super._totalNewNotifications = value;
    });
  }

  late final _$_ApiControllerBaseActionController =
      ActionController(name: '_ApiControllerBase', context: context);

  @override
  void _subscription() {
    final _$actionInfo = _$_ApiControllerBaseActionController.startAction(
        name: '_ApiControllerBase._subscription');
    try {
      return super._subscription();
    } finally {
      _$_ApiControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
