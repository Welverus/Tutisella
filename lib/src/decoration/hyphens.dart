part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `hyphens` style property.
///
/// [🇹🇷] `hyphens` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `hyphens` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(hyphens: Hyphens.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Hyphens extends PageDecorationValue {
  const Hyphens._(super.value) : super._();
  static const none = Hyphens._('none');
  static const manual = Hyphens._('manual');
  static const auto = Hyphens._('auto');
  static const inherit = Hyphens._('inherit');
  static const initial = Hyphens._('initial');
  static const unset = Hyphens._('unset');
  static const revert = Hyphens._('revert');
  static const revertLayer = Hyphens._('revert-layer');
}
