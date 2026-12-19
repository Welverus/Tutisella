part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `marker-end` style property.
///
/// [🇹🇷] `marker-end` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `marker-end` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(markerEnd: MarkerEnd.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MarkerEnd extends PageDecorationValue {
  const MarkerEnd._(super.value) : super._();
  static const none = MarkerEnd._('none');
  static const inherit = MarkerEnd._('inherit');
  static const initial = MarkerEnd._('initial');
  static const unset = MarkerEnd._('unset');
  static const revert = MarkerEnd._('revert');
  static const revertLayer = MarkerEnd._('revert-layer');

  factory MarkerEnd.url(String url) => MarkerEnd._(_cssUrl(url));
}
