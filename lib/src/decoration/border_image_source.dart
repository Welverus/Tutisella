part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-image-source` style property.
///
/// [🇹🇷] `border-image-source` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-image-source` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderImageSource: BorderImageSource.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderImageSource extends PageDecorationValue {
  const BorderImageSource._(super.value) : super._();
  static const none = BorderImageSource._('none');
  static const inherit = BorderImageSource._('inherit');
  static const initial = BorderImageSource._('initial');
  static const unset = BorderImageSource._('unset');
  static const revert = BorderImageSource._('revert');
  static const revertLayer = BorderImageSource._('revert-layer');

  factory BorderImageSource.url(String url) =>
      BorderImageSource._(_cssUrl(url));
}
