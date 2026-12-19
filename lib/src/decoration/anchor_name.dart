part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `anchor-name` style property.
///
/// [🇹🇷] `anchor-name` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `anchor-name` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(anchorName: AnchorName.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AnchorName extends PageDecorationValue {
  const AnchorName._(super.value) : super._();
  static const none = AnchorName._('none');
  static const inherit = AnchorName._('inherit');
  static const initial = AnchorName._('initial');
  static const unset = AnchorName._('unset');
  static const revert = AnchorName._('revert');
  static const revertLayer = AnchorName._('revert-layer');
}
