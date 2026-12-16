part of '../decoration.dart';

final class FontVariantEmoji extends PageDecorationValue {
  const FontVariantEmoji._(super.value) : super._();
  static const normal = FontVariantEmoji._('normal');
  static const text = FontVariantEmoji._('text');
  static const emoji = FontVariantEmoji._('emoji');
  static const unicode = FontVariantEmoji._('unicode');
  static const inherit = FontVariantEmoji._('inherit');
  static const initial = FontVariantEmoji._('initial');
  static const unset = FontVariantEmoji._('unset');
  static const revert = FontVariantEmoji._('revert');
  static const revertLayer = FontVariantEmoji._('revert-layer');
}
