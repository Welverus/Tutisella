part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `overflow-anchor` style property.
///
/// [🇹🇷] `overflow-anchor` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `overflow-anchor` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(overflowAnchor: OverflowAnchor.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OverflowAnchor extends PageDecorationValue {
  const OverflowAnchor._(super.value) : super._();
  static const auto = OverflowAnchor._('auto');
  static const none = OverflowAnchor._('none');
  static const inherit = OverflowAnchor._('inherit');
  static const initial = OverflowAnchor._('initial');
  static const unset = OverflowAnchor._('unset');
  static const revert = OverflowAnchor._('revert');
  static const revertLayer = OverflowAnchor._('revert-layer');
}
