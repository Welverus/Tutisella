part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-font-smoothing` style property.
///
/// [🇹🇷] `webkit-font-smoothing` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-font-smoothing` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitFontSmoothing: WebkitFontSmoothing.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitFontSmoothing extends PageDecorationValue {
  const WebkitFontSmoothing._(super.value) : super._();
  static const auto = WebkitFontSmoothing._('auto');
  static const none = WebkitFontSmoothing._('none');
  static const antialiased = WebkitFontSmoothing._('antialiased');
  static const subpixelAntialiased = WebkitFontSmoothing._(
    'subpixel-antialiased',
  );
  static const inherit = WebkitFontSmoothing._('inherit');
  static const initial = WebkitFontSmoothing._('initial');
  static const unset = WebkitFontSmoothing._('unset');
  static const revert = WebkitFontSmoothing._('revert');
  static const revertLayer = WebkitFontSmoothing._('revert-layer');
}
