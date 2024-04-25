// part of 's_context_menu.dart';

// class SContextMenuRoute<T> extends PopupRoute<T> {
//  // Build a _ContextMenuRoute.
//   _ContextMenuRoute({
//     required List<Widget> actions,
//     required _ContextMenuLocation contextMenuLocation,
//     this.barrierLabel,
//     CupertinoContextMenuBuilder? builder,
//     super.filter,
//     required Rect previousChildRect,
//     super.settings,
//   }) : assert(actions.isNotEmpty),
//        _actions = actions,
//        _builder = builder,
//        _contextMenuLocation = contextMenuLocation,
//        _previousChildRect = previousChildRect;

//   // Barrier color for a Cupertino modal barrier.
//   static const Color _kModalBarrierColor = Color(0x6604040F);

//   final List<Widget> _actions;
//   final CupertinoContextMenuBuilder? _builder;
//   final GlobalKey _childGlobalKey = GlobalKey();
//   final _ContextMenuLocation _contextMenuLocation;
//   bool _externalOffstage = false;
//   bool _internalOffstage = false;
//   Orientation? _lastOrientation;
//   // The Rect of the child at the moment that the CupertinoContextMenu opens.
//   final Rect _previousChildRect;
//   double? _scale = 1.0;
//   final GlobalKey _sheetGlobalKey = GlobalKey();

//   static final CurveTween _curve = CurveTween(
//     curve: Curves.easeOutBack,
//   );
//   static final CurveTween _curveReverse = CurveTween(
//     curve: Curves.easeInBack,
//   );
//   static final RectTween _rectTween = RectTween();
//   static final Animatable<Rect?> _rectAnimatable = _rectTween.chain(_curve);
//   static final RectTween _rectTweenReverse = RectTween();
//   static final Animatable<Rect?> _rectAnimatableReverse = _rectTweenReverse
//     .chain(
//       _curveReverse,
//     );
//   static final RectTween _sheetRectTween = RectTween();
//   final Animatable<Rect?> _sheetRectAnimatable = _sheetRectTween.chain(
//     _curve,
//   );
//   final Animatable<Rect?> _sheetRectAnimatableReverse = _sheetRectTween.chain(
//     _curveReverse,
//   );
//   static final Tween<double> _sheetScaleTween = Tween<double>();
//   static final Animatable<double> _sheetScaleAnimatable = _sheetScaleTween
//     .chain(
//       _curve,
//     );
//   static final Animatable<double> _sheetScaleAnimatableReverse =
//     _sheetScaleTween.chain(
//       _curveReverse,
//     );
//   final Tween<double> _opacityTween = Tween<double>(begin: 0.0, end: 1.0);
//   late Animation<double> _sheetOpacity;

//   @override
//   final String? barrierLabel;

//   @override
//   Color get barrierColor => _kModalBarrierColor;

//   @override
//   bool get barrierDismissible => true;

//   @override
//   bool get semanticsDismissible => false;

//   @override
//   Duration get transitionDuration => _kModalPopupTransitionDuration;

//   // Getting the RenderBox doesn't include the scale from the Transform.scale,
//   // so it's manually accounted for here.
//   static Rect _getScaledRect(GlobalKey globalKey, double scale) {
//     final Rect childRect = _getRect(globalKey);
//     final Size sizeScaled = childRect.size * scale;
//     final Offset offsetScaled = Offset(
//       childRect.left + (childRect.size.width - sizeScaled.width) / 2,
//       childRect.top + (childRect.size.height - sizeScaled.height) / 2,
//     );
//     return offsetScaled & sizeScaled;
//   }

//   // Get the alignment for the _ContextMenuSheet's Transform.scale based on the
//   // contextMenuLocation.
//   static AlignmentDirectional getSheetAlignment(_ContextMenuLocation contextMenuLocation) {
//     switch (contextMenuLocation) {
//       case _ContextMenuLocation.center:
//         return AlignmentDirectional.topCenter;
//       case _ContextMenuLocation.right:
//         return AlignmentDirectional.topEnd;
//       case _ContextMenuLocation.left:
//         return AlignmentDirectional.topStart;
//     }
//   }

//   // The place to start the sheetRect animation from.
//   static Rect _getSheetRectBegin(Orientation? orientation, _ContextMenuLocation contextMenuLocation, Rect childRect, Rect sheetRect) {
//     switch (contextMenuLocation) {
//       case _ContextMenuLocation.center:
//         final Offset target = orientation == Orientation.portrait
//           ? childRect.bottomCenter
//           : childRect.topCenter;
//         final Offset centered = target - Offset(sheetRect.width / 2, 0.0);
//         return centered & sheetRect.size;
//       case _ContextMenuLocation.right:
//         final Offset target = orientation == Orientation.portrait
//           ? childRect.bottomRight
//           : childRect.topRight;
//         return (target - Offset(sheetRect.width, 0.0)) & sheetRect.size;
//       case _ContextMenuLocation.left:
//         final Offset target = orientation == Orientation.portrait
//           ? childRect.bottomLeft
//           : childRect.topLeft;
//         return target & sheetRect.size;
//     }
//   }

//   void _onDismiss(BuildContext context, double scale, double opacity) {
//     _scale = scale;
//     _opacityTween.end = opacity;
//     _sheetOpacity = _opacityTween.animate(CurvedAnimation(
//       parent: animation!,
//       curve: const Interval(0.9, 1.0),
//     ));
//     Navigator.of(context).pop();
//   }

//   // Take measurements on the child and _ContextMenuSheet and update the
//   // animation tweens to match.
//   void _updateTweenRects() {
//     final Rect childRect = _scale == null
//       ? _getRect(_childGlobalKey)
//       : _getScaledRect(_childGlobalKey, _scale!);
//     _rectTween.begin = _previousChildRect;
//     _rectTween.end = childRect;

//     // When opening, the transition happens from the end of the child's bounce
//     // animation to the final state. When closing, it goes from the final state
//     // to the original position before the bounce.
//     final Rect childRectOriginal = Rect.fromCenter(
//       center: _previousChildRect.center,
//       width: _previousChildRect.width / _kOpenScale,
//       height: _previousChildRect.height / _kOpenScale,
//     );

//     final Rect sheetRect = _getRect(_sheetGlobalKey);
//     final Rect sheetRectBegin = _getSheetRectBegin(
//       _lastOrientation,
//       _contextMenuLocation,
//       childRectOriginal,
//       sheetRect,
//     );
//     _sheetRectTween.begin = sheetRectBegin;
//     _sheetRectTween.end = sheetRect;
//     _sheetScaleTween.begin = 0.0;
//     _sheetScaleTween.end = _scale;

//     _rectTweenReverse.begin = childRectOriginal;
//     _rectTweenReverse.end = childRect;
//   }

//   void _setOffstageInternally() {
//     super.offstage = _externalOffstage || _internalOffstage;
//     // It's necessary to call changedInternalState to get the backdrop to
//     // update.
//     changedInternalState();
//   }

//   @override
//   bool didPop(T? result) {
//     _updateTweenRects();
//     return super.didPop(result);
//   }

//   @override
//   set offstage(bool value) {
//     _externalOffstage = value;
//     _setOffstageInternally();
//   }

//   @override
//   TickerFuture didPush() {
//     _internalOffstage = true;
//     _setOffstageInternally();

//     // Render one frame offstage in the final position so that we can take
//     // measurements of its layout and then animate to them.
//     SchedulerBinding.instance.addPostFrameCallback((Duration _) {
//       _updateTweenRects();
//       _internalOffstage = false;
//       _setOffstageInternally();
//     });
//     return super.didPush();
//   }

//   @override
//   Animation<double> createAnimation() {
//     final Animation<double> animation = super.createAnimation();
//     _sheetOpacity = _opacityTween.animate(CurvedAnimation(
//       parent: animation,
//       curve: Curves.linear,
//     ));
//     return animation;
//   }

//   @override
//   Widget buildPage(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) {
//     // This is usually used to build the "page", which is then passed to
//     // buildTransitions as child, the idea being that buildTransitions will
//     // animate the entire page into the scene. In the case of _ContextMenuRoute,
//     // two individual pieces of the page are animated into the scene in
//     // buildTransitions, and a SizedBox.shrink() is returned here.
//     return const SizedBox.shrink();
//   }

//   @override
//   Widget buildTransitions(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
//     return OrientationBuilder(
//       builder: (BuildContext context, Orientation orientation) {
//         _lastOrientation = orientation;

//         // While the animation is running, render everything in a Stack so that
//         // they're movable.
//         if (!animation.isCompleted) {
//           final bool reverse = animation.status == AnimationStatus.reverse;
//           final Rect rect = reverse
//             ? _rectAnimatableReverse.evaluate(animation)!
//             : _rectAnimatable.evaluate(animation)!;
//           final Rect sheetRect = reverse
//             ? _sheetRectAnimatableReverse.evaluate(animation)!
//             : _sheetRectAnimatable.evaluate(animation)!;
//           final double sheetScale = reverse
//             ? _sheetScaleAnimatableReverse.evaluate(animation)
//             : _sheetScaleAnimatable.evaluate(animation);
//           return Stack(
//             children: <Widget>[
//               Positioned.fromRect(
//                 rect: sheetRect,
//                 child: FadeTransition(
//                   opacity: _sheetOpacity,
//                   child: Transform.scale(
//                     alignment: getSheetAlignment(_contextMenuLocation),
//                     scale: sheetScale,
//                     child: _ContextMenuSheet(
//                       key: _sheetGlobalKey,
//                       actions: _actions,
//                       contextMenuLocation: _contextMenuLocation,
//                       orientation: orientation,
//                     ),
//                   ),
//                 ),
//               ),
//               Positioned.fromRect(
//                 key: _childGlobalKey,
//                 rect: rect,
//                 child: _builder!(context, animation),
//               ),
//             ],
//           );
//         }

//         // When the animation is done, just render everything in a static layout
//         // in the final position.
//         return _ContextMenuRouteStatic(
//           actions: _actions,
//           childGlobalKey: _childGlobalKey,
//           contextMenuLocation: _contextMenuLocation,
//           onDismiss: _onDismiss,
//           orientation: orientation,
//           sheetGlobalKey: _sheetGlobalKey,
//           child: _builder!(context, animation),
//         );
//       },
//     );
//   }
// }

