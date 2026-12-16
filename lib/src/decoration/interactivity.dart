part of '../decoration.dart';

final class Interactivity extends PageDecorationValue {
  const Interactivity._(super.value) : super._();
  static const auto = Interactivity._('auto');
  static const inert = Interactivity._('inert');
  static const inherit = Interactivity._('inherit');
  static const initial = Interactivity._('initial');
  static const unset = Interactivity._('unset');
  static const revert = Interactivity._('revert');
  static const revertLayer = Interactivity._('revert-layer');
}
