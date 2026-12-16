part of '../decoration.dart';

final class FontPalette extends PageDecorationValue {
  const FontPalette._(super.value) : super._();
  static const normal = FontPalette._('normal');
  static const light = FontPalette._('light');
  static const dark = FontPalette._('dark');
  static const inherit = FontPalette._('inherit');
  static const initial = FontPalette._('initial');
  static const unset = FontPalette._('unset');
  static const revert = FontPalette._('revert');
  static const revertLayer = FontPalette._('revert-layer');
}
