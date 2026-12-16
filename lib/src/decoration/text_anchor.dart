part of '../decoration.dart';

final class TextAnchor extends PageDecorationValue {
  const TextAnchor._(super.value) : super._();
  static const start = TextAnchor._('start');
  static const middle = TextAnchor._('middle');
  static const end = TextAnchor._('end');
  static const inherit = TextAnchor._('inherit');
  static const initial = TextAnchor._('initial');
  static const unset = TextAnchor._('unset');
  static const revert = TextAnchor._('revert');
  static const revertLayer = TextAnchor._('revert-layer');
}
