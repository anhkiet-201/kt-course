import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/ui/widgets/avatar/avatar.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';
import 'package:kt_course/ui/widgets/makeup_text/makeup_text.dart';

class Sentiment extends StatelessWidget {
  const Sentiment({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 16, right: 16, top: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: context.color.onBackground.withOpacity(0.3)
          )
        )
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox.square(dimension: 50, child: Avatar()),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 16, top: 8, bottom: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _name,
                  _content,
                  _sentimentPlayer,
                  _reactionBar,
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget get _name => Builder(builder: (context) {
        return Row(
          children: [
            Text(
              'kimchi.a',
              style: context.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(
              width: 8,
            ),
            Text(
              '8 giờ',
              style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: context.color.onBackground.withOpacity(0.5)),
            )
          ],
        );
      });


  Widget get _content => Builder(
    builder: (context) {
        var texts = 
'''【脂肪燃焼！無限酢キャベツ】
【材料】(2〜3人前)
キャベツ　1/2玉
わかめ　大さじ2
めんつゆ、お酢　大さじ2ずつ
砂糖、ごま油　小さじ1ずつ
ごま　お好みの量
※塩昆布やノンオイルツナ缶、ラー油を足すのもおすすめ！
【作り方】 #hello
https://chat.zalo.me/
①キャベツをざく切りにし、わかめと水を入れ、ラップして600W3分チン（500Wなら3分40秒）して水気を切る
②①に調味料、ごまを入れて軽く混ぜたら完成
⭐️一晩漬けるとより痩せ効果UP＆味も染みて美味しい🙆‍♂️
酢キャベツには
内臓脂肪の燃焼や
血糖値の急上昇を抑える働きがあります😳
#c #sfds #fsf_dfs
''';
            // print(texts);
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
          MakeupText(text: texts),
          SImage(
            url: 'https://images.squarespace-cdn.com/content/v1/5fd56e513c1f6275809ed7d1/1633502681708-2N00GGCCYRTPVONA8KBF/Cranky+cat.PNG',
            borderRadius: BorderRadius.circular(5),
          )
          ],
        ),
      );
    }
  );

  Widget get _sentimentPlayer => Builder(builder: (context) {
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 16),
          height: 66,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Color.lerp(context.color.background, SColors.cardContainer, 0.5),
            borderRadius: BorderRadius.circular(5)
          ),
          child: Row(
            children: [
              SizedBox.square(
                dimension: 50,
                child: SImage(
                  url:
                      'https://images.squarespace-cdn.com/content/v1/5fd56e513c1f6275809ed7d1/1633502681708-2N00GGCCYRTPVONA8KBF/Cranky+cat.PNG',
                  borderRadius: BorderRadius.circular(5),
                )
                    .animate(onPlay: (controller) => controller.repeat())
                    .shake(duration: 1.seconds, delay: 3.seconds),
              ),
              const SizedBox(
                width: 8,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      'kimchi.a',
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '8 giờ',
                      style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: context.color.onBackground.withOpacity(0.5)),
                    )
                  ],
                ),
              ),
              SButton(
                style: SButtonStyle.wrapItem,
                expand: false,
                child: Icon(Icons.play_circle_fill_rounded, color: context.color.primary,),
              )
            ],
          ),
        );
      });

  Widget get _reactionBar => Row(
    children: [
      _buildReactionButton(
        text: '3424',
        icon: CupertinoIcons.suit_heart
      ),
      _buildReactionButton(
        text: '235',
        icon: CupertinoIcons.chat_bubble
      )
    ],
  );

  Widget _buildReactionButton({required String text, required IconData icon}) {
    return Builder(builder: (context) {
      return Row(
        children: [
          Icon(icon, color: context.color.onBackground,),
          const SizedBox(width: 4,),
          Text(
            text,
            style: context.textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            width: 16,
          ),
        ],
      );
    });
  }
}
