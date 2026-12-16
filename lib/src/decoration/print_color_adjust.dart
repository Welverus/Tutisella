part of '../decoration.dart';

final class PrintColorAdjust extends PageDecorationValue {
  const PrintColorAdjust._(super.value) : super._();
  static const economy = PrintColorAdjust._('economy');
  static const exact = PrintColorAdjust._('exact');
  static const inherit = PrintColorAdjust._('inherit');
  static const initial = PrintColorAdjust._('initial');
  static const unset = PrintColorAdjust._('unset');
  static const revert = PrintColorAdjust._('revert');
  static const revertLayer = PrintColorAdjust._('revert-layer');
}
