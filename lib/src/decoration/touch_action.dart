part of '../decoration.dart';

final class TouchAction extends PageDecorationValue {
  const TouchAction._(super.value) : super._();
  static const auto = TouchAction._('auto');
  static const none = TouchAction._('none');
  static const panX = TouchAction._('pan-x');
  static const panLeft = TouchAction._('pan-left');
  static const panRight = TouchAction._('pan-right');
  static const panY = TouchAction._('pan-y');
  static const panUp = TouchAction._('pan-up');
  static const panDown = TouchAction._('pan-down');
  static const pinchZoom = TouchAction._('pinch-zoom');
  static const manipulation = TouchAction._('manipulation');
  static const panXPanY = TouchAction._('pan-x pan-y');
  static const inherit = TouchAction._('inherit');
  static const initial = TouchAction._('initial');
  static const unset = TouchAction._('unset');
  static const revert = TouchAction._('revert');
  static const revertLayer = TouchAction._('revert-layer');
}
