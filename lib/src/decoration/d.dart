part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `d` style property.
///
/// [🇹🇷] `d` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `d` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(d: D.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class D extends PageDecorationValue {
  const D._(super.value) : super._();
  static const none = D._('none');
  static const inherit = D._('inherit');
  static const initial = D._('initial');
  static const unset = D._('unset');
  static const revert = D._('revert');
  static const revertLayer = D._('revert-layer');
}
