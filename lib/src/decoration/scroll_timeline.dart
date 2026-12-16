part of '../decoration.dart';

final class ScrollTimeline extends PageDecorationValue {
  const ScrollTimeline._(super.value) : super._();
  static const none = ScrollTimeline._('none');
  static const inherit = ScrollTimeline._('inherit');
  static const initial = ScrollTimeline._('initial');
  static const unset = ScrollTimeline._('unset');
  static const revert = ScrollTimeline._('revert');
  static const revertLayer = ScrollTimeline._('revert-layer');
}
