part of '../decoration.dart';

final class TextDecorationColor extends PageDecorationValue {
  const TextDecorationColor._(super.value) : super._();
  static const inherit = TextDecorationColor._('inherit');
  static const initial = TextDecorationColor._('initial');
  static const unset = TextDecorationColor._('unset');
  static const revert = TextDecorationColor._('revert');
  static const revertLayer = TextDecorationColor._('revert-layer');
}
