part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `justify-content` style property.
///
/// [🇹🇷] `justify-content` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `justify-content` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(justifyContent: JustifyContent.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class JustifyContent extends PageDecorationValue {
  const JustifyContent._(super.value) : super._();
  static const normal = JustifyContent._('normal');
  static const spaceBetween = JustifyContent._('space-between');
  static const spaceAround = JustifyContent._('space-around');
  static const spaceEvenly = JustifyContent._('space-evenly');
  static const stretch = JustifyContent._('stretch');
  static const center = JustifyContent._('center');
  static const start = JustifyContent._('start');
  static const end = JustifyContent._('end');
  static const flexStart = JustifyContent._('flex-start');
  static const flexEnd = JustifyContent._('flex-end');
  static const left = JustifyContent._('left');
  static const right = JustifyContent._('right');
  static const safeCenter = JustifyContent._('safe center');
  static const unsafeCenter = JustifyContent._('unsafe center');
  static const safeStart = JustifyContent._('safe start');
  static const safeEnd = JustifyContent._('safe end');
  static const unsafeStart = JustifyContent._('unsafe start');
  static const unsafeEnd = JustifyContent._('unsafe end');
  static const safeFlexStart = JustifyContent._('safe flex-start');
  static const safeFlexEnd = JustifyContent._('safe flex-end');
  static const unsafeFlexStart = JustifyContent._('unsafe flex-start');
  static const unsafeFlexEnd = JustifyContent._('unsafe flex-end');
  static const safeLeft = JustifyContent._('safe left');
  static const safeRight = JustifyContent._('safe right');
  static const unsafeLeft = JustifyContent._('unsafe left');
  static const unsafeRight = JustifyContent._('unsafe right');
  static const inherit = JustifyContent._('inherit');
  static const initial = JustifyContent._('initial');
  static const unset = JustifyContent._('unset');
  static const revert = JustifyContent._('revert');
  static const revertLayer = JustifyContent._('revert-layer');
}
