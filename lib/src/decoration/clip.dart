part of '../decoration.dart';

final class Clip extends PageDecorationValue {
  const Clip._(super.value) : super._();
  static const auto = Clip._('auto');
  static const inherit = Clip._('inherit');
  static const initial = Clip._('initial');
  static const unset = Clip._('unset');
  static const revert = Clip._('revert');
  static const revertLayer = Clip._('revert-layer');
}
