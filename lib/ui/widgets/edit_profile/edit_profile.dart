import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/core/model/gender/gender.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/ui/widgets/avatar/avatar.dart';
import 'package:kt_course/ui/widgets/bouncing_tap_wrapper/bouncing_tap_wrapper.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/custom_textfield/custom_textfield.dart';
import 'package:kt_course/ui/widgets/edit_profile/controller/edit_profile_controller.dart';
import 'package:kt_course/ui/widgets/upload/image/image_upload.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class EditProfile extends StatelessWidget
    with ControllerProvider<EditProfileController>, AuthControllerProvider {
  const EditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _body,
    );
  }

  Widget get _body => Observer(builder: (context) {
        final ctrl = controller(context);
        return ctrl.isLoading
            ? _loading
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _avatar,
                    _nameEdit,
                    _genderEdit,
                    _button,
                  ],
                ),
              );
      });

  Widget get _loading => Builder(builder: (context) {
        return Center(
          child: LoadingAnimationWidget.prograssiveDots(
              color: context.color.onBackground, size: 50),
        );
      });

  Widget get _avatar => Observer(builder: (context) {
        final ctrl = controller(context);
        return Column(
          children: [
            SizedBox.square(
              dimension: 200,
              child: AnimatedSwitcher(
                duration: 300.ms,
                child: ctrl.isPickedFile
                    ? ImageUpload(controller: ctrl.uploadController)
                    : const Avatar(
                        radius: 5,
                      ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            SizedBox(
              height: 35,
              width: 200,
              child: SButton(
                onPressed: ctrl.imageAction,
                expand: false,
                style: SButtonStyle.outlined,
                child: Text(
                  (ctrl.isPickedFile ? 'remove' : 'change').tr(),
                  style: context.textTheme.labelSmall?.copyWith(fontSize: 11),
                ),
              ),
            ),
          ],
        );
      });

  Widget get _nameEdit => Builder(builder: (context) {
        final ctrl = controller(context);
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'your_name'.tr(),
                style: context.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(
                height: 10,
              ),
              CustomTextField(
                controller: ctrl.nameController,
              ),
            ],
          ),
        );
      });

  Widget get _genderEdit => Builder(builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'gender'.tr(),
                style: context.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(
                height: 10,
              ),
              Wrap(
                children:
                    Gender.values.map((e) => _buildGenderSelector(e)).toList(),
              ),
            ],
          ),
        );
      });

  Widget _buildGenderSelector(Gender gender) {
    return Observer(builder: (context) {
      final ctrl = controller(context);
      final isSelected = gender == ctrl.changeGender;
      return Padding(
        padding: const EdgeInsets.all(2.0),
        child: BouncingTapWaraper(
          child: IconButton.outlined(
            onPressed: () => ctrl.selectGender(gender),
            icon: Text(
              gender.title.tr(),
              style: context.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: context.color.onBackground
                    .withOpacity(isSelected ? 1.0 : 0.5),
              ),
            ),
            style: IconButton.styleFrom(
              minimumSize: const Size(50, 50),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              side: BorderSide(
                color:
                    context.color.outline.withOpacity(isSelected ? 1.0 : 0.5),
                width: 2,
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget get _button => Observer(builder: (context) {
        final ctrl = controller(context);
        return SButton(
          padding: const EdgeInsets.all(16),
          onPressed: ctrl.isValid ? ctrl.submit : null,
          child: Text('submit'.tr()),
        );
      });
}
