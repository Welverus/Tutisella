part of '../decoration.dart';

final class FontLanguageOverride extends PageDecorationValue {
  const FontLanguageOverride._(super.value) : super._();
  static const normal = FontLanguageOverride._('normal');
  static const inherit = FontLanguageOverride._('inherit');
  static const initial = FontLanguageOverride._('initial');
  static const unset = FontLanguageOverride._('unset');
  static const revert = FontLanguageOverride._('revert');
  static const revertLayer = FontLanguageOverride._('revert-layer');
}
