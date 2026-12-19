part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `all` style property.
///
/// [🇹🇷] `all` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `all` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(all: All.initial)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class All extends PageDecorationValue {
  const All._(super.value) : super._();
  static const initial = All._('initial');
  static const inherit = All._('inherit');
  static const unset = All._('unset');
  static const revert = All._('revert');
  static const revertLayer = All._('revert-layer');
}
