part of '../decoration.dart';

final class ScrollTimelineAxis extends PageDecorationValue {
  const ScrollTimelineAxis._(super.value) : super._();
  static const block = ScrollTimelineAxis._('block');
  static const inline = ScrollTimelineAxis._('inline');
  static const x = ScrollTimelineAxis._('x');
  static const y = ScrollTimelineAxis._('y');
  static const inherit = ScrollTimelineAxis._('inherit');
  static const initial = ScrollTimelineAxis._('initial');
  static const unset = ScrollTimelineAxis._('unset');
  static const revert = ScrollTimelineAxis._('revert');
  static const revertLayer = ScrollTimelineAxis._('revert-layer');
}
