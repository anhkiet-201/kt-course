// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:kt_course/ui/pages/library/controller/library_controller.dart';
import 'package:kt_course/ui/pages/library/library_page.dart';
import 'package:kt_course/ui/pages/premium/controller/premium_controller.dart';
import 'package:kt_course/ui/pages/premium/premium_page.dart';
import 'package:kt_course/ui/pages/search/controller/search_controller.dart'
    as s;
import 'package:kt_course/ui/pages/discover/controller/discover_controller.dart';
import 'package:kt_course/ui/pages/discover/discover_page.dart';
import 'package:kt_course/ui/pages/search/search_page.dart';
import 'package:kt_course/ui/pages/social/controller/social_controller.dart';
import 'package:kt_course/ui/pages/social/social_page.dart';
import 'package:kt_course/ui/widgets/common/keep_alive_page.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
import 'package:provider/provider.dart';
part 'tab_bar_controller.g.dart';

class TabBarController = _TabBarControllerBase with _$TabBarController;

abstract class _TabBarControllerBase extends BaseController with Store {
  @observable
  TabBarPredefine currentTab = TabBarPredefine.discover;

  late final PageController pageController =
      PageController(initialPage: currentTab.index);

  @action
  changeTab(int tabIndex) {
    currentTab = TabBarPredefine.values[tabIndex];
    pageController.animateToPage(tabIndex,
        duration: const Duration(milliseconds: 300), curve: Curves.linear);
  }

  @action
  reset() {
    changeTab(0);
  }

  @override
  FutureOr onDispose() {
    pageController.dispose();
  }
}

enum TabBarPredefine {
  discover,
  search,
  premium,
  library,
  social;

  String get title => switch (this) {
        discover => 'discover',
        search => 'search',
        premium => 'premium',
        social => 'social',
        library => 'library'
      };

  IconData get icon => switch (this) {
        discover => Icons.home_rounded,
        search => Icons.search_rounded,
        premium => Icons.payment_rounded,
        social => Icons.social_distance_rounded,
        library => Icons.library_music_rounded
      };

  bool get shouldHidePlayer => switch (this) {
    social => true,
    _ => false,
  };

  Widget get page => switch (this) {
        discover => KeepAlivePage(
            child: Provider(
              create: (_) => DiscoverController(),
              child: const DiscoverPage(),
            ),
          ),
        search => KeepAlivePage(
            child: Provider(
              create: (_) => s.SearchController(),
              child: const SearchPage(),
            ),
          ),
        premium => KeepAlivePage(
            child: Provider(
              create: (_) => PremiumController(),
              child: const PremiumPage(),
            ),
          ),
        social => KeepAlivePage(
            child: Provider(
              create: (_) => SocialController(),
              child: const SocialPage(),
            ),
          ),
          library => KeepAlivePage(
            child: Provider(
              create: (_) => LibraryController(),
              child: const LibraryPage(),
            ),
          )
      };
}
