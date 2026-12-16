part of '../decoration.dart';

final class TextCombineUpright extends PageDecorationValue {
  const TextCombineUpright._(super.value) : super._();
  static const none = TextCombineUpright._('none');
  static const all = TextCombineUpright._('all');
  static const digits = TextCombineUpright._('digits');
  static const inherit = TextCombineUpright._('inherit');
  static const initial = TextCombineUpright._('initial');
  static const unset = TextCombineUpright._('unset');
  static const revert = TextCombineUpright._('revert');
  static const revertLayer = TextCombineUpright._('revert-layer');
}
