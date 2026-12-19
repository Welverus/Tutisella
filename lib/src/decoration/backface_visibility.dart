part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `backface-visibility` style property.
///
/// [🇹🇷] `backface-visibility` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `backface-visibility` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(backfaceVisibility: BackfaceVisibility.visible)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BackfaceVisibility extends PageDecorationValue {
  const BackfaceVisibility._(super.value) : super._();
  static const visible = BackfaceVisibility._('visible');
  static const hidden = BackfaceVisibility._('hidden');
  static const inherit = BackfaceVisibility._('inherit');
  static const initial = BackfaceVisibility._('initial');
  static const unset = BackfaceVisibility._('unset');
  static const revert = BackfaceVisibility._('revert');
  static const revertLayer = BackfaceVisibility._('revert-layer');
}
