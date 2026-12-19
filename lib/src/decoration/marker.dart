part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `marker` style property.
///
/// [🇹🇷] `marker` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `marker` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(marker: Marker.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Marker extends PageDecorationValue {
  const Marker._(super.value) : super._();
  static const none = Marker._('none');
  static const inherit = Marker._('inherit');
  static const initial = Marker._('initial');
  static const unset = Marker._('unset');
  static const revert = Marker._('revert');
  static const revertLayer = Marker._('revert-layer');

  factory Marker.url(String url) => Marker._(_cssUrl(url));
}
