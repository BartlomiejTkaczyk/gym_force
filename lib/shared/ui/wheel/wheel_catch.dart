import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';

/// Lets the wheel in [child] take a finger put down on it while the page
/// around it still moves after a fling.
///
/// A page that moves keeps touches from what it shows, also for the second
/// or so it creeps on looking still. A finger put down on the wheel then
/// only stops the page and drags it. Here, once the page is slower than
/// [maxPageSpeed], such a finger stops the page and turns the wheel.
class WheelCatch extends HookWidget {
  const WheelCatch({super.key, required this.controller, required this.child});

  /// The controller of the wheel in [child].
  final FixedExtentScrollController controller;

  /// The wheel; a finger is caught within its bounds.
  final Widget child;

  /// In logical pixels a second. A faster page keeps the finger: one that
  /// flings the page again as the wheel passes under it is not after the
  /// wheel.
  static const maxPageSpeed = 600.0;

  @override
  Widget build(BuildContext context) {
    use(_WheelCatchHook(controller));
    return child;
  }
}

class _WheelCatchHook extends Hook<void> {
  const _WheelCatchHook(this.controller);

  final FixedExtentScrollController controller;

  @override
  _WheelCatchState createState() => _WheelCatchState();
}

class _WheelCatchState extends HookState<void, _WheelCatchHook> {
  late final _recognizer = _EagerVerticalDragGestureRecognizer()
    ..onStart = (details) {
      final controller = hook.controller;
      if (!controller.hasClients) return;
      _drag = controller.position.drag(details, () => _drag = null);
    }
    ..onUpdate = (details) {
      _drag?.update(details);
    }
    ..onEnd = (details) {
      _drag?.end(details);
    }
    ..onCancel = () {
      _drag?.cancel();
    };

  /// The wheel being turned by a finger caught.
  Drag? _drag;

  /// The position of the page around the wheel.
  ScrollPosition? _page;
  double _pagePixels = 0;
  Duration _pageStamp = Duration.zero;

  /// How fast the page moved in the last frame it moved in; infinite when
  /// not known.
  double _pageSpeed = double.infinity;

  /// Whether the page has stopped within the event being handled. A finger
  /// put down on a page that moves stops it at once, before the finger gets
  /// here.
  bool _pageJustStopped = false;

  @override
  void initHook() {
    super.initHook();
    GestureBinding.instance.pointerRouter.addGlobalRoute(_onPointer);
  }

  @override
  void build(BuildContext context) {
    final behavior = ScrollConfiguration.of(context);
    final trackerOf = behavior.velocityTrackerBuilder(context);
    _recognizer
      ..supportedDevices = behavior.dragDevices
      ..gestureSettings = MediaQuery.maybeGestureSettingsOf(context)
      // The finger joins while its touching down is being handled, so the
      // recognizer never sees that. The tracker is told of it here: a
      // finger lifted without a move must still have a speed, zero.
      ..velocityTrackerBuilder = (event) {
        return trackerOf(event)
          ..addPosition(event.timeStamp, event.localPosition);
      };
    _watch(Scrollable.maybeOf(context)?.position);
  }

  void _watch(ScrollPosition? page) {
    if (page == _page) return;
    _unwatch();
    _page = page;
    _pageSpeed = double.infinity;
    page?.addListener(_onPageMoved);
    page?.isScrollingNotifier.addListener(_onPageScrolling);
  }

  void _unwatch() {
    _page?.removeListener(_onPageMoved);
    _page?.isScrollingNotifier.removeListener(_onPageScrolling);
  }

  void _onPageMoved() {
    final page = _page!;
    final now = SchedulerBinding.instance.currentSystemFrameTimeStamp;
    final seconds =
        (now - _pageStamp).inMicroseconds / Duration.microsecondsPerSecond;
    // Between frames the page is moved by a finger; the frame takes it in.
    if (seconds <= 0) return;
    // The first frame after a while says nothing of the speed.
    _pageSpeed = seconds > 0.1
        ? double.infinity
        : (page.pixels - _pagePixels).abs() / seconds;
    _pagePixels = page.pixels;
    _pageStamp = now;
  }

  void _onPageScrolling() {
    if (_page!.isScrollingNotifier.value) return;
    _pageJustStopped = true;
    scheduleMicrotask(() => _pageJustStopped = false);
  }

  void _onPointer(PointerEvent event) {
    if (event is! PointerDownEvent) return;
    if (!_pageJustStopped || _pageSpeed > WheelCatch.maxPageSpeed) return;
    final controller = hook.controller;
    if (!controller.hasClients) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.attached) return;
    if (!box.size.contains(box.globalToLocal(event.position))) return;
    // The page lets touches through again, now that it stands: nothing lies
    // over the wheel if what is hit first is a part of the wheel. A finger
    // on a text hits its span first, which is no part of anything drawn.
    final hit = HitTestResult();
    WidgetsBinding.instance.hitTestInView(hit, event.position, event.viewId);
    var target = hit.path
        .map((entry) => entry.target)
        .whereType<RenderObject>()
        .firstOrNull;
    while (target != box) {
      if (target == null) return;
      target = target.parent;
    }

    final physics = controller.position.physics;
    _recognizer
      ..minFlingDistance = physics.minFlingDistance
      ..minFlingVelocity = physics.minFlingVelocity
      ..maxFlingVelocity = physics.maxFlingVelocity
      ..addPointer(event);
  }

  @override
  void dispose() {
    GestureBinding.instance.pointerRouter.removeGlobalRoute(_onPointer);
    _unwatch();
    _recognizer.dispose();
    super.dispose();
  }
}

/// A vertical drag that takes the finger as soon as it is down, ahead of
/// the page, which would otherwise take it once it moves.
class _EagerVerticalDragGestureRecognizer
    extends VerticalDragGestureRecognizer {
  @override
  void addAllowedPointer(PointerDownEvent event) {
    super.addAllowedPointer(event);
    resolve(GestureDisposition.accepted);
  }
}
