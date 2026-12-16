part of '../decoration.dart';

final class BoxDecorationBreak extends PageDecorationValue {
  const BoxDecorationBreak._(super.value) : super._();
  static const slice = BoxDecorationBreak._('slice');
  static const clone = BoxDecorationBreak._('clone');
  static const inherit = BoxDecorationBreak._('inherit');
  static const initial = BoxDecorationBreak._('initial');
  static const unset = BoxDecorationBreak._('unset');
  static const revert = BoxDecorationBreak._('revert');
  static const revertLayer = BoxDecorationBreak._('revert-layer');
}
