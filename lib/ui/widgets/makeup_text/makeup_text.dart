import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/constants.dart';
import 'package:kt_course/common/extensions/iterable_extension.dart';
import 'package:url_launcher/url_launcher.dart';

class MakeupText extends StatelessWidget {
  MakeupText({super.key, required String text,}) {
     _decomposedTexts = text.split('\n').map((e) => e.split(' ')).toList();
  }
  late final List<List<String>> _decomposedTexts;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: _decomposedTexts.map((e) {
          return TextSpan(
            children: e.map((e) {
            if (Constants.linkRegx.hasMatch(e)) {
              return _buildHyperlink(e, context);
            }
            if (e.startsWith('#')) {
              return _buildHastags(e, context);
            }
            return TextSpan(text: e);
          }).interleavedInsert(
            const TextSpan(text: ' '),
          ).toList());
        }).interleavedInsert(
          const TextSpan(text: '\n'),
        ).toList(),
      ),
    );
  }

  TextSpan _buildHyperlink(String url, BuildContext context) => TextSpan(
                  text: url,
                  style: TextStyle(color: context.color.primary),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () { launchUrl(Uri.parse(url));
                  },
                );
          
  TextSpan _buildHastags(String hastags, BuildContext context) => TextSpan(
        text: hastags,
        style: TextStyle(
          color: context.color.primary,
          fontWeight: FontWeight.bold,
          decoration: TextDecoration.underline,
          decorationColor: context.color.primary,
        ),
        recognizer: TapGestureRecognizer()
          ..onTap = () {

          },
      );
}