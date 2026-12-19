part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-text-security` style property.
///
/// [🇹🇷] `webkit-text-security` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-text-security` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitTextSecurity: WebkitTextSecurity.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitTextSecurity extends PageDecorationValue {
  const WebkitTextSecurity._(super.value) : super._();
  static const none = WebkitTextSecurity._('none');
  static const circle = WebkitTextSecurity._('circle');
  static const disc = WebkitTextSecurity._('disc');
  static const square = WebkitTextSecurity._('square');
  static const inherit = WebkitTextSecurity._('inherit');
  static const initial = WebkitTextSecurity._('initial');
  static const unset = WebkitTextSecurity._('unset');
  static const revert = WebkitTextSecurity._('revert');
  static const revertLayer = WebkitTextSecurity._('revert-layer');
}
