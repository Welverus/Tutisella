part of '../decoration.dart';

final class DynamicRangeLimit extends PageDecorationValue {
  const DynamicRangeLimit._(super.value) : super._();
  static const standard = DynamicRangeLimit._('standard');
  static const noLimit = DynamicRangeLimit._('no-limit');
  static const constrained = DynamicRangeLimit._('constrained');
  static const inherit = DynamicRangeLimit._('inherit');
  static const initial = DynamicRangeLimit._('initial');
  static const unset = DynamicRangeLimit._('unset');
  static const revert = DynamicRangeLimit._('revert');
  static const revertLayer = DynamicRangeLimit._('revert-layer');
}
