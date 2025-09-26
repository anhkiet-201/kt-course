import 'dart:ui';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/base/exception/api_error.dart';
import 'package:kt_course/core/navigation/material_page_route_custom.dart';
import 'package:kt_course/core/navigation/navigator.dart' as nav;
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

var globalContext = nav.Navigator.globalContext;

class NavigatorImpl implements nav.Navigator {
  @override
  void pop({Object? result}) {
    nav.Navigator.navigationKey.currentState?.pop(result);
  }

  @override
  Future<T?>? push<T>(
    Widget page, {
    nav.PushType type = nav.PushType.nomal,
    Duration? duration,
    nav.NavigatorAnimationType animationType = nav.NavigatorAnimationType.fade,
    String? routeName,
  }) {
    final pageRoute = PageRouteCustom<T>(
      builder: (_) {
        return page;
      },
      settings: RouteSettings(
        name: routeName,
      ),
    );
    return switch (type) {
      nav.PushType.nomal =>
        nav.Navigator.navigationKey.currentState?.push(pageRoute),
      nav.PushType.replace =>
        nav.Navigator.navigationKey.currentState?.pushReplacement(pageRoute),
      nav.PushType.replaceAll => nav.Navigator.navigationKey.currentState
          ?.pushAndRemoveUntil(pageRoute, (_) => false),
    };
  }

  @override
  void showSnackBar({String? message, error}) {
    final overlay = nav.Navigator.navigationKey.currentState?.overlay;
    if (overlay == null) return;
    final parseMessage = error != null
        ? error is APIError
            ? error.messages.join('\n')
            : 'Something is wrong!'
        : message;
    showTopSnackBar(
      overlay,
      Material(
        color: Colors.transparent,
        child: DecoratedBox(
          decoration: BoxDecoration(
              color: const Color.fromARGB(80, 85, 85, 85),
              borderRadius: BorderRadius.circular(10)),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.info,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Builder(builder: (context) {
                          return Text(
                            parseMessage?.tr(context: context) ?? '',
                            style: const TextStyle(
                                color: Colors.white, fontSize: 16),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Future<T?>? showBottomSheet<T>(Widget page,
      {double maxChildSize = 0.9,
      bool showDragHandle = true,
      Color? backgroundColor,
      double initialChildSize = 0.5,
      bool snap = true,
      String? title,
      List<double>? snapSizes}) {
    final context = nav.Navigator.globalContext;
    if (context == null) return null;
    return showCupertinoModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        elevation: 0,
        duration: const Duration(milliseconds: 300),
        // isScrollControlled: true,
        // useRootNavigator: true,
        // useSafeArea: true,
        isDismissible: true,
        expand: true,
        // shape: const RoundedRectangleBorder(
        //     borderRadius: BorderRadius.vertical(top: Radius.circular(15))),
        builder: (ctx) {
          return ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
            child: Container(
              color: backgroundColor ?? context.color.background,
              child: Scaffold(
                backgroundColor: Colors.transparent,
                appBar: AppBar(
                  title: Builder(builder: (titleContext) {
                    return Text(
                      title?.tr(context: titleContext) ?? '',
                      style: context.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    );
                  }),
                  centerTitle: true,
                  leading: const CloseButton(),
                  surfaceTintColor: Colors.transparent,
                ),
                body: page,
              ),
            ),
          );
        });
  }

  @override
  Future<T?>? showConfirmSheet<T>(Widget page) {
    final context = nav.Navigator.globalContext;
    if (context == null) return null;
    return showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      elevation: 0,
      isDismissible: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Container(
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: context.color.background,
              borderRadius: BorderRadius.circular(20),
            ),
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: context.color.onBackground,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const SizedBox(
                        height: 5,
                        width: 50,
                      ),
                    ),
                  ),
                  page,
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Future<T?>? showCustomDialog<T>({required Widget content}) {
    final context = nav.Navigator.globalContext;
    if (context == null) return null;
    return showDialog<T>(
        context: context,
        builder: (_) {
          return AlertDialog(
            backgroundColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            shadowColor: Colors.transparent,
            elevation: 0,
            contentPadding: EdgeInsets.zero,
            insetPadding: EdgeInsets.zero,
            content: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: content,
                  ),
                ),
              ),
            ),
          );
        });
  }
}
