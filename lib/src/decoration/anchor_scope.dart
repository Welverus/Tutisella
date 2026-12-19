part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `anchor-scope` style property.
///
/// [🇹🇷] `anchor-scope` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `anchor-scope` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(anchorScope: AnchorScope.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AnchorScope extends PageDecorationValue {
  const AnchorScope._(super.value) : super._();
  static const none = AnchorScope._('none');
  static const all = AnchorScope._('all');
  static const inherit = AnchorScope._('inherit');
  static const initial = AnchorScope._('initial');
  static const unset = AnchorScope._('unset');
  static const revert = AnchorScope._('revert');
  static const revertLayer = AnchorScope._('revert-layer');
}
