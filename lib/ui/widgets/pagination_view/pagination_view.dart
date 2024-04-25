import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/ui/widgets/pagination_view/controller/pagination_view_controller.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:visibility_detector/visibility_detector.dart';

class PaginationView<T> extends StatelessWidget {
  final PaginationViewController<T> controller;
  final Widget Function(
    BuildContext context,
    int index,
    T data,
  ) listItemBuilder;

  final double? paddingTop;
  final double? paddingBottom;
  final Widget? emptyWidget;
  final Widget? loadingWidget;

  const PaginationView({
    super.key,
    required this.controller,
    required this.listItemBuilder,
    this.paddingTop,
    this.paddingBottom,
    this.emptyWidget,
    this.loadingWidget,
  });

  static const _refreshIndicatorExtent = 85.0;
  static const _refreshTriggerPullDistance = 100.0;

  @override
  Widget build(BuildContext context) {
    return Observer(builder: (context) {
      return controller.isLoading ? (loadingWidget ?? _loading) : _pagination;
    });
  }

  Widget get _loading => Builder(
        builder: (context) {
          return Center(
              child: LoadingAnimationWidget.newtonCradle(
                  color: context.color.onBackground, size: 50));
        },
      );

  Widget get _pagination => Builder(builder: (context) {
        return CustomScrollView(
          controller: controller.scrollController,
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            SliverPadding(
              padding: EdgeInsets.only(
                  top: paddingTop ?? context.mediaQueryPadding.top),
              sliver: !controller.enablePullDown
                  ? null
                  : CupertinoSliverRefreshControl(
                      onRefresh: () async {
                        await controller.onRefresh();
                      },
                      refreshIndicatorExtent: _refreshIndicatorExtent,
                      refreshTriggerPullDistance: _refreshTriggerPullDistance,
                      builder: (context, refreshState, pulledExtent,
                          refreshTriggerPullDistance, refreshIndicatorExtent) {
                        return SafeArea(
                            child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Center(
                            child: LoadingAnimationWidget.discreteCircle(
                                color: context.color.onBackground, size: 25),
                          ),
                        ));
                      },
                    ),
            ),
            _list,
            SliverToBoxAdapter(
              child: Observer(builder: (context) {
                return controller.shouldShowLoadmore
                    ? VisibilityDetector(
                        key: const Key('load-more-key'),
                        onVisibilityChanged: (VisibilityInfo info) {
                          if (info.visibleFraction >= 0.5) {
                            controller.onLoadMore();
                          }
                        },
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: SizedBox(
                            height: 100,
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                        ),
                      )
                    : const SizedBox.shrink();
              }),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: paddingBottom ?? context.mediaQueryPadding.bottom,
              ),
            ),
          ],
        );
      });

  Widget get _list => Observer(
        builder: ((context) {
          // print('Debug 112 Rerender ${controller.data.length}');
          return controller.data.isEmpty
              ? (emptyWidget ?? _empty)
              : SliverList.builder(
                  itemCount: controller.data.length,
                  itemBuilder: (
                    BuildContext context,
                    int index,
                  ) {
                    /// Build item
                    return listItemBuilder(
                      context,
                      index,
                      controller.data[index],
                    );
                  },
                );
        }),
      );

  Widget get _empty => SliverToBoxAdapter(
        child: Builder(builder: (context) {
          return SizedBox(
            height: context.height * 0.8,
            child: const Center(
              child: Text('Empty'),
            ),
          );
        }),
      );
}
