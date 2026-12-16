part of '../decoration.dart';

final class TextShadow extends PageDecorationValue {
  const TextShadow._(super.value) : super._();
  static const none = TextShadow._('none');
  static const inherit = TextShadow._('inherit');
  static const initial = TextShadow._('initial');
  static const unset = TextShadow._('unset');
  static const revert = TextShadow._('revert');
  static const revertLayer = TextShadow._('revert-layer');

  factory TextShadow.offset({
    required num x,
    required num y,
    num blur = 0,
    Color color = Color.currentColor,
  }) => TextShadow._(_cssShadow(x, y, blur, color));

  factory TextShadow.combine(List<TextShadow> shadows) =>
      TextShadow._(shadows.isEmpty ? 'none' : _cssCompound(shadows, ', '));
}
