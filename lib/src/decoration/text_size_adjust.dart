part of '../decoration.dart';

final class TextSizeAdjust extends PageDecorationValue {
  const TextSizeAdjust._(super.value) : super._();
  static const none = TextSizeAdjust._('none');
  static const auto = TextSizeAdjust._('auto');
  static const inherit = TextSizeAdjust._('inherit');
  static const initial = TextSizeAdjust._('initial');
  static const unset = TextSizeAdjust._('unset');
  static const revert = TextSizeAdjust._('revert');
  static const revertLayer = TextSizeAdjust._('revert-layer');

  factory TextSizeAdjust.percent(num value) =>
      TextSizeAdjust._('${_cssNumber(value)}%');
}
