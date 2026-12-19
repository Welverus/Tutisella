part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `align-self` style property.
///
/// [🇹🇷] `align-self` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `align-self` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(alignSelf: AlignSelf.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AlignSelf extends PageDecorationValue {
  const AlignSelf._(super.value) : super._();
  static const auto = AlignSelf._('auto');
  static const normal = AlignSelf._('normal');
  static const stretch = AlignSelf._('stretch');
  static const baseline = AlignSelf._('baseline');
  static const center = AlignSelf._('center');
  static const start = AlignSelf._('start');
  static const end = AlignSelf._('end');
  static const selfStart = AlignSelf._('self-start');
  static const selfEnd = AlignSelf._('self-end');
  static const flexStart = AlignSelf._('flex-start');
  static const flexEnd = AlignSelf._('flex-end');
  static const anchorCenter = AlignSelf._('anchor-center');
  static const firstBaseline = AlignSelf._('first baseline');
  static const lastBaseline = AlignSelf._('last baseline');
  static const safeCenter = AlignSelf._('safe center');
  static const unsafeCenter = AlignSelf._('unsafe center');
  static const safeStart = AlignSelf._('safe start');
  static const safeEnd = AlignSelf._('safe end');
  static const unsafeStart = AlignSelf._('unsafe start');
  static const unsafeEnd = AlignSelf._('unsafe end');
  static const safeFlexStart = AlignSelf._('safe flex-start');
  static const safeFlexEnd = AlignSelf._('safe flex-end');
  static const unsafeFlexStart = AlignSelf._('unsafe flex-start');
  static const unsafeFlexEnd = AlignSelf._('unsafe flex-end');
  static const safeSelfStart = AlignSelf._('safe self-start');
  static const safeSelfEnd = AlignSelf._('safe self-end');
  static const unsafeSelfStart = AlignSelf._('unsafe self-start');
  static const unsafeSelfEnd = AlignSelf._('unsafe self-end');
  static const inherit = AlignSelf._('inherit');
  static const initial = AlignSelf._('initial');
  static const unset = AlignSelf._('unset');
  static const revert = AlignSelf._('revert');
  static const revertLayer = AlignSelf._('revert-layer');
}
