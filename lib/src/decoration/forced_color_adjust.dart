part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `forced-color-adjust` style property.
///
/// [🇹🇷] `forced-color-adjust` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `forced-color-adjust` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(forcedColorAdjust: ForcedColorAdjust.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ForcedColorAdjust extends PageDecorationValue {
  const ForcedColorAdjust._(super.value) : super._();
  static const auto = ForcedColorAdjust._('auto');
  static const none = ForcedColorAdjust._('none');
  static const preserveParentColor = ForcedColorAdjust._(
    'preserve-parent-color',
  );
  static const inherit = ForcedColorAdjust._('inherit');
  static const initial = ForcedColorAdjust._('initial');
  static const unset = ForcedColorAdjust._('unset');
  static const revert = ForcedColorAdjust._('revert');
  static const revertLayer = ForcedColorAdjust._('revert-layer');
}
