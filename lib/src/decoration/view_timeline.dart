part of '../decoration.dart';

final class ViewTimeline extends PageDecorationValue {
  const ViewTimeline._(super.value) : super._();
  static const none = ViewTimeline._('none');
  static const inherit = ViewTimeline._('inherit');
  static const initial = ViewTimeline._('initial');
  static const unset = ViewTimeline._('unset');
  static const revert = ViewTimeline._('revert');
  static const revertLayer = ViewTimeline._('revert-layer');
}
