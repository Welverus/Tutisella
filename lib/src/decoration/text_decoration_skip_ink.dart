part of '../decoration.dart';

final class TextDecorationSkipInk extends PageDecorationValue {
  const TextDecorationSkipInk._(super.value) : super._();
  static const auto = TextDecorationSkipInk._('auto');
  static const all = TextDecorationSkipInk._('all');
  static const none = TextDecorationSkipInk._('none');
  static const inherit = TextDecorationSkipInk._('inherit');
  static const initial = TextDecorationSkipInk._('initial');
  static const unset = TextDecorationSkipInk._('unset');
  static const revert = TextDecorationSkipInk._('revert');
  static const revertLayer = TextDecorationSkipInk._('revert-layer');
}
