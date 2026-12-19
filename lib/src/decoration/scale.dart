part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scale` style property.
///
/// [🇹🇷] `scale` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scale` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scale: Scale.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Scale extends PageDecorationValue {
  const Scale._(super.value) : super._();
  static const none = Scale._('none');
  static const inherit = Scale._('inherit');
  static const initial = Scale._('initial');
  static const unset = Scale._('unset');
  static const revert = Scale._('revert');
  static const revertLayer = Scale._('revert-layer');

  factory Scale.number(num value) => Scale._(_cssNumber(value));

  factory Scale.percent(num value) => Scale._('${_cssNumber(value)}%');
}
