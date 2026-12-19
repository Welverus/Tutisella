part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-mask-box-image` style property.
///
/// [🇹🇷] `webkit-mask-box-image` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-mask-box-image` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitMaskBoxImage: WebkitMaskBoxImage.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitMaskBoxImage extends PageDecorationValue {
  const WebkitMaskBoxImage._(super.value) : super._();
  static const none = WebkitMaskBoxImage._('none');
  static const inherit = WebkitMaskBoxImage._('inherit');
  static const initial = WebkitMaskBoxImage._('initial');
  static const unset = WebkitMaskBoxImage._('unset');
  static const revert = WebkitMaskBoxImage._('revert');
  static const revertLayer = WebkitMaskBoxImage._('revert-layer');

  factory WebkitMaskBoxImage.url(String url) =>
      WebkitMaskBoxImage._(_cssUrl(url));
}
