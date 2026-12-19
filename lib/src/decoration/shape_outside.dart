part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `shape-outside` style property.
///
/// [🇹🇷] `shape-outside` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `shape-outside` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(shapeOutside: ShapeOutside.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ShapeOutside extends PageDecorationValue {
  const ShapeOutside._(super.value) : super._();
  static const none = ShapeOutside._('none');
  static const contentBox = ShapeOutside._('content-box');
  static const paddingBox = ShapeOutside._('padding-box');
  static const borderBox = ShapeOutside._('border-box');
  static const marginBox = ShapeOutside._('margin-box');
  static const inherit = ShapeOutside._('inherit');
  static const initial = ShapeOutside._('initial');
  static const unset = ShapeOutside._('unset');
  static const revert = ShapeOutside._('revert');
  static const revertLayer = ShapeOutside._('revert-layer');

  factory ShapeOutside.url(String url) => ShapeOutside._(_cssUrl(url));
}
