part of '../decoration.dart';

final class TextBoxEdge extends PageDecorationValue {
  const TextBoxEdge._(super.value) : super._();
  static const auto = TextBoxEdge._('auto');
  static const text = TextBoxEdge._('text');
  static const cap = TextBoxEdge._('cap');
  static const ex = TextBoxEdge._('ex');
  static const ideographic = TextBoxEdge._('ideographic');
  static const ideographicInk = TextBoxEdge._('ideographic-ink');
  static const inherit = TextBoxEdge._('inherit');
  static const initial = TextBoxEdge._('initial');
  static const unset = TextBoxEdge._('unset');
  static const revert = TextBoxEdge._('revert');
  static const revertLayer = TextBoxEdge._('revert-layer');
}
