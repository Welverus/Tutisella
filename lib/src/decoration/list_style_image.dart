part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `list-style-image` style property.
///
/// [🇹🇷] `list-style-image` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `list-style-image` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(listStyleImage: ListStyleImage.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ListStyleImage extends PageDecorationValue {
  const ListStyleImage._(super.value) : super._();
  static const none = ListStyleImage._('none');
  static const inherit = ListStyleImage._('inherit');
  static const initial = ListStyleImage._('initial');
  static const unset = ListStyleImage._('unset');
  static const revert = ListStyleImage._('revert');
  static const revertLayer = ListStyleImage._('revert-layer');

  factory ListStyleImage.url(String url) => ListStyleImage._(_cssUrl(url));
}
