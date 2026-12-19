part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `marker-start` style property.
///
/// [🇹🇷] `marker-start` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `marker-start` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(markerStart: MarkerStart.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MarkerStart extends PageDecorationValue {
  const MarkerStart._(super.value) : super._();
  static const none = MarkerStart._('none');
  static const inherit = MarkerStart._('inherit');
  static const initial = MarkerStart._('initial');
  static const unset = MarkerStart._('unset');
  static const revert = MarkerStart._('revert');
  static const revertLayer = MarkerStart._('revert-layer');

  factory MarkerStart.url(String url) => MarkerStart._(_cssUrl(url));
}
