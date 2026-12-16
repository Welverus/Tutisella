part of '../decoration.dart';

final class MozUserFocus extends PageDecorationValue {
  const MozUserFocus._(super.value) : super._();
  static const ignore = MozUserFocus._('ignore');
  static const normal = MozUserFocus._('normal');
  static const selectAfter = MozUserFocus._('select-after');
  static const selectBefore = MozUserFocus._('select-before');
  static const selectMenu = MozUserFocus._('select-menu');
  static const selectSame = MozUserFocus._('select-same');
  static const selectAll = MozUserFocus._('select-all');
  static const none = MozUserFocus._('none');
  static const inherit = MozUserFocus._('inherit');
  static const initial = MozUserFocus._('initial');
  static const unset = MozUserFocus._('unset');
  static const revert = MozUserFocus._('revert');
  static const revertLayer = MozUserFocus._('revert-layer');
}
