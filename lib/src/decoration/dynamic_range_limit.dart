part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `dynamic-range-limit` style property.
///
/// [🇹🇷] `dynamic-range-limit` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `dynamic-range-limit` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(dynamicRangeLimit: DynamicRangeLimit.standard)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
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
