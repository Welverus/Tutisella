part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-touch-callout` style property.
///
/// [🇹🇷] `webkit-touch-callout` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-touch-callout` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitTouchCallout: WebkitTouchCallout.defaultValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitTouchCallout extends PageDecorationValue {
  const WebkitTouchCallout._(super.value) : super._();
  static const defaultValue = WebkitTouchCallout._('default');
  static const none = WebkitTouchCallout._('none');
  static const inherit = WebkitTouchCallout._('inherit');
  static const initial = WebkitTouchCallout._('initial');
  static const unset = WebkitTouchCallout._('unset');
  static const revert = WebkitTouchCallout._('revert');
  static const revertLayer = WebkitTouchCallout._('revert-layer');
}
