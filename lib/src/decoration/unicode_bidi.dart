part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `unicode-bidi` style property.
///
/// [🇹🇷] `unicode-bidi` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `unicode-bidi` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(unicodeBidi: UnicodeBidi.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class UnicodeBidi extends PageDecorationValue {
  const UnicodeBidi._(super.value) : super._();
  static const normal = UnicodeBidi._('normal');
  static const embed = UnicodeBidi._('embed');
  static const isolate = UnicodeBidi._('isolate');
  static const bidiOverride = UnicodeBidi._('bidi-override');
  static const isolateOverride = UnicodeBidi._('isolate-override');
  static const plaintext = UnicodeBidi._('plaintext');
  static const inherit = UnicodeBidi._('inherit');
  static const initial = UnicodeBidi._('initial');
  static const unset = UnicodeBidi._('unset');
  static const revert = UnicodeBidi._('revert');
  static const revertLayer = UnicodeBidi._('revert-layer');
}
