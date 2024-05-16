import 'package:flutter/cupertino.dart';
import 'package:kt_course/common/color/color.dart';

class WaveProgress extends StatelessWidget {
  const WaveProgress({
    super.key,
    this.height = 50,
    this.waveRate = 1,
    this.startProgress = 0,
    this.endProgress = 100,
    this.activeColor,
    this.inActiveColor,
  });
  final double height;
  final double waveRate;
  final int startProgress;
  final int endProgress;
  final Color? activeColor;
  final Color? inActiveColor;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final maxCell = constraints.maxWidth ~/ (10 / waveRate);
        return Row(
          children: [
            for (int i = 0; i < maxCell; i++) _buildWaveItem(i, maxCell)
          ],
        );
      },
    );
  }

  Widget _buildWaveItem(int index, int maxCell) => Builder(builder: (context) {
        final i =
            index - (((index ~/ 4) * 4) + (((index + 1) % 4) == 0 ? 2 : 0));
        final progress = (((index + 1) / maxCell) * 100).toInt();
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 2 / waveRate),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: (progress >= startProgress && progress <= endProgress)
                  ? (activeColor ?? context.color.primary)
                  : (inActiveColor ?? context.color.onBackground),
              borderRadius: BorderRadius.circular(5),
            ),
            child: SizedBox(
              height: height * ((i * 4 + 2) * 0.1),
              width: 6 / waveRate,
            ),
          ),
        );
      });
}
