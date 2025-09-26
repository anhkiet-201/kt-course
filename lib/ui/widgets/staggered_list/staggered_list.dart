import 'package:flutter/material.dart';

class StaggeredList extends StatelessWidget {
  const StaggeredList({
    super.key,
    required this.length,
    this.spacing = 8,
    required this.builder,
    this.padding = const EdgeInsets.all(8),
    this.countColumn = 3,
  });

  final int length;
  final double spacing;
  final Widget Function(int index) builder;
  final EdgeInsets padding;
  final int countColumn;

  @override
  Widget build(BuildContext context) {
    final totalRow = (length ~/ countColumn) + (length % countColumn > 0 ? 1 : 0);
    final staggeredMap = List.generate(totalRow, (columnIndex) {
      return List.generate(countColumn, (rowIndex) {
        final index = columnIndex * 3 + rowIndex;
        return index >= length ? null : builder(index);
      }).where((element) => element != null).toList();
    });
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: length == 0 ? EdgeInsets.zero : padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int i = 0; i < staggeredMap.length; i++)
            Padding(
              padding: EdgeInsets.only(
                  bottom: i < (staggeredMap.length - 1) ? 10 : 0),
              child: Row(
                children: [
                  for (int j = 0; j < staggeredMap[i].length; j++)
                    Padding(
                      padding: EdgeInsets.only(
                          right: j < (staggeredMap[i].length - 1) ? 10 : 0),
                      child: staggeredMap[i][j],
                    )
                ],
              ),
            )
        ],
      ),
    );
  }
}
