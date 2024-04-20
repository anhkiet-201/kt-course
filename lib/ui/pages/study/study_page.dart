import 'package:flutter/material.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/global/mobile_ads/ads_type/ads_type.dart';
import 'package:kt_course/ui/pages/study/controller/study_controller.dart';
import 'package:kt_course/ui/widgets/ads/s_ads.dart';

class StudyPage extends StatelessWidget
  with ControllerProvider<StudyController> {
  StudyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SAds(BannerType.standard());
  }
}
