part of '../decoration.dart';

final class MozOrient extends PageDecorationValue {
  const MozOrient._(super.value) : super._();
  static const inline = MozOrient._('inline');
  static const block = MozOrient._('block');
  static const horizontal = MozOrient._('horizontal');
  static const vertical = MozOrient._('vertical');
  static const inherit = MozOrient._('inherit');
  static const initial = MozOrient._('initial');
  static const unset = MozOrient._('unset');
  static const revert = MozOrient._('revert');
  static const revertLayer = MozOrient._('revert-layer');
}
