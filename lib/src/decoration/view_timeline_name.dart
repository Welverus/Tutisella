part of '../decoration.dart';

final class ViewTimelineName extends PageDecorationValue {
  const ViewTimelineName._(super.value) : super._();
  static const none = ViewTimelineName._('none');
  static const inherit = ViewTimelineName._('inherit');
  static const initial = ViewTimelineName._('initial');
  static const unset = ViewTimelineName._('unset');
  static const revert = ViewTimelineName._('revert');
  static const revertLayer = ViewTimelineName._('revert-layer');
}
