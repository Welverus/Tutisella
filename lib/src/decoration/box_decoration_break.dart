part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `box-decoration-break` style property.
///
/// [🇹🇷] `box-decoration-break` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `box-decoration-break` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(boxDecorationBreak: BoxDecorationBreak.slice)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BoxDecorationBreak extends PageDecorationValue {
  const BoxDecorationBreak._(super.value) : super._();
  static const slice = BoxDecorationBreak._('slice');
  static const clone = BoxDecorationBreak._('clone');
  static const inherit = BoxDecorationBreak._('inherit');
  static const initial = BoxDecorationBreak._('initial');
  static const unset = BoxDecorationBreak._('unset');
  static const revert = BoxDecorationBreak._('revert');
  static const revertLayer = BoxDecorationBreak._('revert-layer');
}
