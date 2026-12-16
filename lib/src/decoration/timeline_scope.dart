part of '../decoration.dart';

final class TimelineScope extends PageDecorationValue {
  const TimelineScope._(super.value) : super._();
  static const none = TimelineScope._('none');
  static const inherit = TimelineScope._('inherit');
  static const initial = TimelineScope._('initial');
  static const unset = TimelineScope._('unset');
  static const revert = TimelineScope._('revert');
  static const revertLayer = TimelineScope._('revert-layer');
}
