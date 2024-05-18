import 'package:kt_course/core/di/Injector.dart';
import 'package:kt_course/global/demo_player/controller/demo_player_controller.dart';

mixin DemoPlayerControllerProvider {
  DemoPlayerController get demoPlayerController => injector.get<DemoPlayerController>();
}