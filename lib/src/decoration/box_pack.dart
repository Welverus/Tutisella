part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `box-pack` style property.
///
/// [🇹🇷] `box-pack` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `box-pack` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(boxPack: BoxPack.start)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BoxPack extends PageDecorationValue {
  const BoxPack._(super.value) : super._();
  static const start = BoxPack._('start');
  static const center = BoxPack._('center');
  static const end = BoxPack._('end');
  static const justify = BoxPack._('justify');
  static const inherit = BoxPack._('inherit');
  static const initial = BoxPack._('initial');
  static const unset = BoxPack._('unset');
  static const revert = BoxPack._('revert');
  static const revertLayer = BoxPack._('revert-layer');
}
