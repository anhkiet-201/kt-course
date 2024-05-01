import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/create_playlist/controller/create_playlist_controller.dart';
import 'package:kt_course/ui/widgets/custom_textfield/custom_textfield.dart';

class CreatePlaylist extends StatelessWidget
    with ControllerProvider<CreatePlaylistController> {
  const CreatePlaylist({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = controller(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          CustomTextField(
            controller: ctrl.editingController,
            hintText: 'Enter your playlist\'s name',
          ),
          Observer(builder: (context) {
            return SButton(
              onPressed: ctrl.isvalid ? ctrl.createPlaylist : null,
              child: ctrl.isLoading
                  ? const SizedBox.square(
                      dimension: 12,
                      child: CircularProgressIndicator(),
                    )
                  : const Text(
                      'Create',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            );
          }),
        ],
      ),
    );
  }
}
