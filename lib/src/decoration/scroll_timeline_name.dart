part of '../decoration.dart';

final class ScrollTimelineName extends PageDecorationValue {
  const ScrollTimelineName._(super.value) : super._();
  static const none = ScrollTimelineName._('none');
  static const inherit = ScrollTimelineName._('inherit');
  static const initial = ScrollTimelineName._('initial');
  static const unset = ScrollTimelineName._('unset');
  static const revert = ScrollTimelineName._('revert');
  static const revertLayer = ScrollTimelineName._('revert-layer');
}
