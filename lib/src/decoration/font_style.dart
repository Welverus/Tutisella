part of '../decoration.dart';

final class FontStyle extends PageDecorationValue {
  const FontStyle._(super.value) : super._();
  static const normal = FontStyle._('normal');
  static const italic = FontStyle._('italic');
  static const oblique = FontStyle._('oblique');
  static const inherit = FontStyle._('inherit');
  static const initial = FontStyle._('initial');
  static const unset = FontStyle._('unset');
  static const revert = FontStyle._('revert');
  static const revertLayer = FontStyle._('revert-layer');
}
