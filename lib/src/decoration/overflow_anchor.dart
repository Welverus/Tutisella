part of '../decoration.dart';

final class OverflowAnchor extends PageDecorationValue {
  const OverflowAnchor._(super.value) : super._();
  static const auto = OverflowAnchor._('auto');
  static const none = OverflowAnchor._('none');
  static const inherit = OverflowAnchor._('inherit');
  static const initial = OverflowAnchor._('initial');
  static const unset = OverflowAnchor._('unset');
  static const revert = OverflowAnchor._('revert');
  static const revertLayer = OverflowAnchor._('revert-layer');
}
