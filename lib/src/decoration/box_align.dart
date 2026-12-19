part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `box-align` style property.
///
/// [🇹🇷] `box-align` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `box-align` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(boxAlign: BoxAlign.start)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BoxAlign extends PageDecorationValue {
  const BoxAlign._(super.value) : super._();
  static const start = BoxAlign._('start');
  static const center = BoxAlign._('center');
  static const end = BoxAlign._('end');
  static const baseline = BoxAlign._('baseline');
  static const stretch = BoxAlign._('stretch');
  static const inherit = BoxAlign._('inherit');
  static const initial = BoxAlign._('initial');
  static const unset = BoxAlign._('unset');
  static const revert = BoxAlign._('revert');
  static const revertLayer = BoxAlign._('revert-layer');
}
