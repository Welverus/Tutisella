part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-marker-group` style property.
///
/// [🇹🇷] `scroll-marker-group` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-marker-group` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollMarkerGroup: ScrollMarkerGroup.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollMarkerGroup extends PageDecorationValue {
  const ScrollMarkerGroup._(super.value) : super._();
  static const none = ScrollMarkerGroup._('none');
  static const before = ScrollMarkerGroup._('before');
  static const after = ScrollMarkerGroup._('after');
  static const inherit = ScrollMarkerGroup._('inherit');
  static const initial = ScrollMarkerGroup._('initial');
  static const unset = ScrollMarkerGroup._('unset');
  static const revert = ScrollMarkerGroup._('revert');
  static const revertLayer = ScrollMarkerGroup._('revert-layer');
}
