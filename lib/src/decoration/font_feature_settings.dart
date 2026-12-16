part of '../decoration.dart';

final class FontFeatureSettings extends PageDecorationValue {
  const FontFeatureSettings._(super.value) : super._();
  static const normal = FontFeatureSettings._('normal');
  static const inherit = FontFeatureSettings._('inherit');
  static const initial = FontFeatureSettings._('initial');
  static const unset = FontFeatureSettings._('unset');
  static const revert = FontFeatureSettings._('revert');
  static const revertLayer = FontFeatureSettings._('revert-layer');
}
