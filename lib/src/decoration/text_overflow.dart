part of '../decoration.dart';

final class TextOverflow extends PageDecorationValue {
  const TextOverflow._(super.value) : super._();
  static const clip = TextOverflow._('clip');
  static const ellipsis = TextOverflow._('ellipsis');
  static const inherit = TextOverflow._('inherit');
  static const initial = TextOverflow._('initial');
  static const unset = TextOverflow._('unset');
  static const revert = TextOverflow._('revert');
  static const revertLayer = TextOverflow._('revert-layer');
}
