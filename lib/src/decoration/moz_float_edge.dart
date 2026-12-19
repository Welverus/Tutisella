part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `moz-float-edge` style property.
///
/// [🇹🇷] `moz-float-edge` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `moz-float-edge` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(mozFloatEdge: MozFloatEdge.borderBox)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MozFloatEdge extends PageDecorationValue {
  const MozFloatEdge._(super.value) : super._();
  static const borderBox = MozFloatEdge._('border-box');
  static const contentBox = MozFloatEdge._('content-box');
  static const marginBox = MozFloatEdge._('margin-box');
  static const paddingBox = MozFloatEdge._('padding-box');
  static const inherit = MozFloatEdge._('inherit');
  static const initial = MozFloatEdge._('initial');
  static const unset = MozFloatEdge._('unset');
  static const revert = MozFloatEdge._('revert');
  static const revertLayer = MozFloatEdge._('revert-layer');
}
