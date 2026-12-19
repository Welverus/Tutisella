part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `justify-self` style property.
///
/// [🇹🇷] `justify-self` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `justify-self` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(justifySelf: JustifySelf.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class JustifySelf extends PageDecorationValue {
  const JustifySelf._(super.value) : super._();
  static const auto = JustifySelf._('auto');
  static const normal = JustifySelf._('normal');
  static const stretch = JustifySelf._('stretch');
  static const baseline = JustifySelf._('baseline');
  static const center = JustifySelf._('center');
  static const start = JustifySelf._('start');
  static const end = JustifySelf._('end');
  static const selfStart = JustifySelf._('self-start');
  static const selfEnd = JustifySelf._('self-end');
  static const flexStart = JustifySelf._('flex-start');
  static const flexEnd = JustifySelf._('flex-end');
  static const left = JustifySelf._('left');
  static const right = JustifySelf._('right');
  static const anchorCenter = JustifySelf._('anchor-center');
  static const firstBaseline = JustifySelf._('first baseline');
  static const lastBaseline = JustifySelf._('last baseline');
  static const safeCenter = JustifySelf._('safe center');
  static const unsafeCenter = JustifySelf._('unsafe center');
  static const safeStart = JustifySelf._('safe start');
  static const safeEnd = JustifySelf._('safe end');
  static const unsafeStart = JustifySelf._('unsafe start');
  static const unsafeEnd = JustifySelf._('unsafe end');
  static const safeFlexStart = JustifySelf._('safe flex-start');
  static const safeFlexEnd = JustifySelf._('safe flex-end');
  static const unsafeFlexStart = JustifySelf._('unsafe flex-start');
  static const unsafeFlexEnd = JustifySelf._('unsafe flex-end');
  static const safeSelfStart = JustifySelf._('safe self-start');
  static const safeSelfEnd = JustifySelf._('safe self-end');
  static const unsafeSelfStart = JustifySelf._('unsafe self-start');
  static const unsafeSelfEnd = JustifySelf._('unsafe self-end');
  static const safeLeft = JustifySelf._('safe left');
  static const safeRight = JustifySelf._('safe right');
  static const unsafeLeft = JustifySelf._('unsafe left');
  static const unsafeRight = JustifySelf._('unsafe right');
  static const inherit = JustifySelf._('inherit');
  static const initial = JustifySelf._('initial');
  static const unset = JustifySelf._('unset');
  static const revert = JustifySelf._('revert');
  static const revertLayer = JustifySelf._('revert-layer');
}
