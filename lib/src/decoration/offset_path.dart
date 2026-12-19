part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `offset-path` style property.
///
/// [🇹🇷] `offset-path` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `offset-path` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(offsetPath: OffsetPath.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OffsetPath extends PageDecorationValue {
  const OffsetPath._(super.value) : super._();
  static const none = OffsetPath._('none');
  static const contentBox = OffsetPath._('content-box');
  static const paddingBox = OffsetPath._('padding-box');
  static const borderBox = OffsetPath._('border-box');
  static const fillBox = OffsetPath._('fill-box');
  static const strokeBox = OffsetPath._('stroke-box');
  static const viewBox = OffsetPath._('view-box');
  static const inherit = OffsetPath._('inherit');
  static const initial = OffsetPath._('initial');
  static const unset = OffsetPath._('unset');
  static const revert = OffsetPath._('revert');
  static const revertLayer = OffsetPath._('revert-layer');

  factory OffsetPath.url(String url) => OffsetPath._(_cssUrl(url));
}
