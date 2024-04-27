import 'package:flutter/material.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/ui/pages/social/controller/social_controller.dart';
import 'package:kt_course/ui/widgets/sentiment/sentiment.dart';

class SocialPage extends StatelessWidget
  with ControllerProvider<SocialController> {
  const SocialPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(child: Column(
        children: [
          Sentiment(),
          Sentiment(),
        ],
      )),
    );
  }
}
