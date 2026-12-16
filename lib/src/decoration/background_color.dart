part of '../decoration.dart';

final class BackgroundColor extends PageDecorationValue {
  const BackgroundColor._(super.value) : super._();
  static const inherit = BackgroundColor._('inherit');
  static const initial = BackgroundColor._('initial');
  static const unset = BackgroundColor._('unset');
  static const revert = BackgroundColor._('revert');
  static const revertLayer = BackgroundColor._('revert-layer');
}
