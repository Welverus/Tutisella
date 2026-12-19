part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-overflow` style property.
///
/// [🇹🇷] `text-overflow` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-overflow` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textOverflow: TextOverflow.clip)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextOverflow extends PageDecorationValue {
  const TextOverflow._(super.value) : super._();
  static const clip = TextOverflow._('clip');
  static const ellipsis = TextOverflow._('ellipsis');
  static const inherit = TextOverflow._('inherit');
  static const initial = TextOverflow._('initial');
  static const unset = TextOverflow._('unset');
  static const revert = TextOverflow._('revert');
  static const revertLayer = TextOverflow._('revert-layer');
}
