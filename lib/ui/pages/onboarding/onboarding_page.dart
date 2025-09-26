import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/gen/assets.gen.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/ui/pages/onboarding/controller/onboarding_controller.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class OnboardingPage extends StatelessWidget
    with ControllerProvider<OnboardingController>, AuthControllerProvider {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white.withOpacity(0.2),
              Colors.transparent,
              Colors.transparent
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: _content,
          ),
        ),
      ),
    );
  }

  Widget get _content => Column(
        children: [
          _appLogo,
          _introText,
          Observer(builder: (context) {
            return controller(context).isLoading || authController.isSyncing
                ? _loading
                : _optionsButton;
          })
        ],
      );

  Widget get _loading => Observer(builder: (context) {
        return SizedBox(
          height: 400,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                LoadingAnimationWidget.prograssiveDots(
                    color: context.color.onBackground, size: 50),
                Text(authController.isSyncing ? 'Syncing data...' : '')
              ],
            ),
          ),
        );
      });

  /// App logo
  Widget get _appLogo => Padding(
        padding: const EdgeInsets.all(70),
        child: AspectRatio(
          aspectRatio: 1,
          child: SImage(url: Assets.images.appLogo),
        ),
      );

  /// Intro text
  Widget get _introText => Builder(builder: (context) {
        return Text(
          'intro_text'.tr(args: ['app_name'.tr()]),
          textAlign: TextAlign.center,
          style: context.textTheme.headlineMedium?.copyWith(
              color: context.color.onBackground, fontWeight: FontWeight.bold),
        );
      });

  Widget get _optionsButton => Builder(builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 65, horizontal: 30),
          child: Column(
            children: [
              _signUpButton,
              _signInWithGoogle,
              _signIn,
            ],
          ),
        );
      });

  Widget get _signUpButton => Builder(builder: (context) {
        return SButton(
          onPressed: controller(context).signUp,
          child: Text(
            'Đăng ký miễn phí',
            style: context.textTheme.labelLarge?.copyWith(
              color: context.color.background,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      });

  Widget get _signInWithGoogle => Builder(builder: (context) {
        return SButton(
          style: SButtonStyle.outlined,
          onPressed: controller(context).signInWithGoogle,
          child: Text(
            'Tiếp tục với Google',
            style: context.textTheme.labelLarge?.copyWith(
              color: context.color.onBackground,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      });

  Widget get _signIn => Builder(builder: (context) {
        return SButton(
          style: SButtonStyle.text,
          onPressed: controller(context).signIn,
          child: Text(
            'Đăng nhập',
            style: context.textTheme.labelLarge?.copyWith(
              color: context.color.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      });
}
