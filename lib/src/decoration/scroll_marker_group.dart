part of '../decoration.dart';

final class ScrollMarkerGroup extends PageDecorationValue {
  const ScrollMarkerGroup._(super.value) : super._();
  static const none = ScrollMarkerGroup._('none');
  static const before = ScrollMarkerGroup._('before');
  static const after = ScrollMarkerGroup._('after');
  static const inherit = ScrollMarkerGroup._('inherit');
  static const initial = ScrollMarkerGroup._('initial');
  static const unset = ScrollMarkerGroup._('unset');
  static const revert = ScrollMarkerGroup._('revert');
  static const revertLayer = ScrollMarkerGroup._('revert-layer');
}
