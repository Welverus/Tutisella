part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `white-space` style property.
///
/// [🇹🇷] `white-space` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `white-space` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(whiteSpace: WhiteSpace.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WhiteSpace extends PageDecorationValue {
  const WhiteSpace._(super.value) : super._();
  static const normal = WhiteSpace._('normal');
  static const pre = WhiteSpace._('pre');
  static const preWrap = WhiteSpace._('pre-wrap');
  static const preLine = WhiteSpace._('pre-line');
  static const collapse = WhiteSpace._('collapse');
  static const preserve = WhiteSpace._('preserve');
  static const preserveBreaks = WhiteSpace._('preserve-breaks');
  static const preserveSpaces = WhiteSpace._('preserve-spaces');
  static const breakSpaces = WhiteSpace._('break-spaces');
  static const wrap = WhiteSpace._('wrap');
  static const nowrap = WhiteSpace._('nowrap');
  static const preserveNowrap = WhiteSpace._('preserve nowrap');
  static const inherit = WhiteSpace._('inherit');
  static const initial = WhiteSpace._('initial');
  static const unset = WhiteSpace._('unset');
  static const revert = WhiteSpace._('revert');
  static const revertLayer = WhiteSpace._('revert-layer');
}
