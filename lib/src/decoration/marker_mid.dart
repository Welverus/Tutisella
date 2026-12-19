part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `marker-mid` style property.
///
/// [🇹🇷] `marker-mid` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `marker-mid` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(markerMid: MarkerMid.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MarkerMid extends PageDecorationValue {
  const MarkerMid._(super.value) : super._();
  static const none = MarkerMid._('none');
  static const inherit = MarkerMid._('inherit');
  static const initial = MarkerMid._('initial');
  static const unset = MarkerMid._('unset');
  static const revert = MarkerMid._('revert');
  static const revertLayer = MarkerMid._('revert-layer');

  factory MarkerMid.url(String url) => MarkerMid._(_cssUrl(url));
}
