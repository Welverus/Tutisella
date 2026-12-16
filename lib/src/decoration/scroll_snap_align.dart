part of '../decoration.dart';

final class ScrollSnapAlign extends PageDecorationValue {
  const ScrollSnapAlign._(super.value) : super._();
  static const none = ScrollSnapAlign._('none');
  static const start = ScrollSnapAlign._('start');
  static const end = ScrollSnapAlign._('end');
  static const center = ScrollSnapAlign._('center');
  static const centerCenter = ScrollSnapAlign._('center center');
  static const inherit = ScrollSnapAlign._('inherit');
  static const initial = ScrollSnapAlign._('initial');
  static const unset = ScrollSnapAlign._('unset');
  static const revert = ScrollSnapAlign._('revert');
  static const revertLayer = ScrollSnapAlign._('revert-layer');
}
