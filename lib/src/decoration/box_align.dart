part of '../decoration.dart';

final class BoxAlign extends PageDecorationValue {
  const BoxAlign._(super.value) : super._();
  static const start = BoxAlign._('start');
  static const center = BoxAlign._('center');
  static const end = BoxAlign._('end');
  static const baseline = BoxAlign._('baseline');
  static const stretch = BoxAlign._('stretch');
  static const inherit = BoxAlign._('inherit');
  static const initial = BoxAlign._('initial');
  static const unset = BoxAlign._('unset');
  static const revert = BoxAlign._('revert');
  static const revertLayer = BoxAlign._('revert-layer');
}
