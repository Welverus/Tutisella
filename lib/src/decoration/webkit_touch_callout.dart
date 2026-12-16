part of '../decoration.dart';

final class WebkitTouchCallout extends PageDecorationValue {
  const WebkitTouchCallout._(super.value) : super._();
  static const defaultValue = WebkitTouchCallout._('default');
  static const none = WebkitTouchCallout._('none');
  static const inherit = WebkitTouchCallout._('inherit');
  static const initial = WebkitTouchCallout._('initial');
  static const unset = WebkitTouchCallout._('unset');
  static const revert = WebkitTouchCallout._('revert');
  static const revertLayer = WebkitTouchCallout._('revert-layer');
}
