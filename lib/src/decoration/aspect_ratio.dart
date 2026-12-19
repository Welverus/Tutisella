part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `aspect-ratio` style property.
///
/// [🇹🇷] `aspect-ratio` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `aspect-ratio` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(aspectRatio: AspectRatio.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AspectRatio extends PageDecorationValue {
  const AspectRatio._(super.value) : super._();
  static const auto = AspectRatio._('auto');
  static const inherit = AspectRatio._('inherit');
  static const initial = AspectRatio._('initial');
  static const unset = AspectRatio._('unset');
  static const revert = AspectRatio._('revert');
  static const revertLayer = AspectRatio._('revert-layer');

  factory AspectRatio.number(num value) =>
      AspectRatio._(_cssNumber(value, min: 0));

  factory AspectRatio.ratio(num width, num height) {
    if (!width.isFinite || !height.isFinite || width <= 0 || height <= 0) {
      log.warning(
        'En boy oranının ölçüleri pozitif ve sonlu olmalı. auto kullanılıyor.',
        sender: 'CSS',
      );
      return auto;
    }
    return AspectRatio._('${_cssNumber(width)} / ${_cssNumber(height)}');
  }
}
