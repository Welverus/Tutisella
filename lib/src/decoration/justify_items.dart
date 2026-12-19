part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `justify-items` style property.
///
/// [🇹🇷] `justify-items` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `justify-items` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(justifyItems: JustifyItems.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class JustifyItems extends PageDecorationValue {
  const JustifyItems._(super.value) : super._();
  static const normal = JustifyItems._('normal');
  static const stretch = JustifyItems._('stretch');
  static const baseline = JustifyItems._('baseline');
  static const center = JustifyItems._('center');
  static const start = JustifyItems._('start');
  static const end = JustifyItems._('end');
  static const selfStart = JustifyItems._('self-start');
  static const selfEnd = JustifyItems._('self-end');
  static const flexStart = JustifyItems._('flex-start');
  static const flexEnd = JustifyItems._('flex-end');
  static const left = JustifyItems._('left');
  static const right = JustifyItems._('right');
  static const legacy = JustifyItems._('legacy');
  static const anchorCenter = JustifyItems._('anchor-center');
  static const firstBaseline = JustifyItems._('first baseline');
  static const lastBaseline = JustifyItems._('last baseline');
  static const safeCenter = JustifyItems._('safe center');
  static const unsafeCenter = JustifyItems._('unsafe center');
  static const safeStart = JustifyItems._('safe start');
  static const safeEnd = JustifyItems._('safe end');
  static const unsafeStart = JustifyItems._('unsafe start');
  static const unsafeEnd = JustifyItems._('unsafe end');
  static const safeFlexStart = JustifyItems._('safe flex-start');
  static const safeFlexEnd = JustifyItems._('safe flex-end');
  static const unsafeFlexStart = JustifyItems._('unsafe flex-start');
  static const unsafeFlexEnd = JustifyItems._('unsafe flex-end');
  static const safeSelfStart = JustifyItems._('safe self-start');
  static const safeSelfEnd = JustifyItems._('safe self-end');
  static const unsafeSelfStart = JustifyItems._('unsafe self-start');
  static const unsafeSelfEnd = JustifyItems._('unsafe self-end');
  static const safeLeft = JustifyItems._('safe left');
  static const safeRight = JustifyItems._('safe right');
  static const unsafeLeft = JustifyItems._('unsafe left');
  static const unsafeRight = JustifyItems._('unsafe right');
  static const legacyLeft = JustifyItems._('legacy left');
  static const legacyRight = JustifyItems._('legacy right');
  static const legacyCenter = JustifyItems._('legacy center');
  static const inherit = JustifyItems._('inherit');
  static const initial = JustifyItems._('initial');
  static const unset = JustifyItems._('unset');
  static const revert = JustifyItems._('revert');
  static const revertLayer = JustifyItems._('revert-layer');
}
