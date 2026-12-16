part of '../decoration.dart';

final class InterpolateSize extends PageDecorationValue {
  const InterpolateSize._(super.value) : super._();
  static const numericOnly = InterpolateSize._('numeric-only');
  static const allowKeywords = InterpolateSize._('allow-keywords');
  static const inherit = InterpolateSize._('inherit');
  static const initial = InterpolateSize._('initial');
  static const unset = InterpolateSize._('unset');
  static const revert = InterpolateSize._('revert');
  static const revertLayer = InterpolateSize._('revert-layer');
}
