import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:kt_course/global/tabbar/controller/tab_bar_controller.dart';
import 'package:kt_course/global/tabbar/tab_bar_controller_provider.dart';
import 'package:kt_course/ui/pages/home/controller/home_controller.dart';
import 'package:kt_course/ui/widgets/mini_player_control/mini_player_control.dart';
import 'package:kt_course/ui/widgets/tab_bar/tab_bar.dart' as tab;

class HomePage extends StatelessWidget
    with
        ControllerProvider<HomeController>,
        TabBarControllerProvider,
        PlayerControllerProvider {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pageView,
      bottomNavigationBar: const tab.TabBar(),
      floatingActionButton: Observer(builder: (context) {
        return (playerController.hasPlayer &&
                !tabbarController.currentTab.shouldHidePlayer)
            ? const MiniPlayerControl()
            : const SizedBox.shrink();
      }),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget get _pageView => Builder(builder: (context) {
        return PageView(
          physics: const NeverScrollableScrollPhysics(),
          controller: tabbarController.pageController,
          children: TabBarPredefine.values.map((e) => e.page).toList(),
        );
      });
}
