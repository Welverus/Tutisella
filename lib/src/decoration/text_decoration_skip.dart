part of '../decoration.dart';

final class TextDecorationSkip extends PageDecorationValue {
  const TextDecorationSkip._(super.value) : super._();
  static const none = TextDecorationSkip._('none');
  static const objects = TextDecorationSkip._('objects');
  static const spaces = TextDecorationSkip._('spaces');
  static const leadingSpaces = TextDecorationSkip._('leading-spaces');
  static const trailingSpaces = TextDecorationSkip._('trailing-spaces');
  static const edges = TextDecorationSkip._('edges');
  static const boxDecoration = TextDecorationSkip._('box-decoration');
  static const inherit = TextDecorationSkip._('inherit');
  static const initial = TextDecorationSkip._('initial');
  static const unset = TextDecorationSkip._('unset');
  static const revert = TextDecorationSkip._('revert');
  static const revertLayer = TextDecorationSkip._('revert-layer');
}
