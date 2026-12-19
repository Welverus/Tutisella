part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `align-items` style property.
///
/// [🇹🇷] `align-items` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `align-items` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(alignItems: AlignItems.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AlignItems extends PageDecorationValue {
  const AlignItems._(super.value) : super._();
  static const normal = AlignItems._('normal');
  static const stretch = AlignItems._('stretch');
  static const baseline = AlignItems._('baseline');
  static const center = AlignItems._('center');
  static const start = AlignItems._('start');
  static const end = AlignItems._('end');
  static const selfStart = AlignItems._('self-start');
  static const selfEnd = AlignItems._('self-end');
  static const flexStart = AlignItems._('flex-start');
  static const flexEnd = AlignItems._('flex-end');
  static const anchorCenter = AlignItems._('anchor-center');
  static const firstBaseline = AlignItems._('first baseline');
  static const lastBaseline = AlignItems._('last baseline');
  static const safeCenter = AlignItems._('safe center');
  static const unsafeCenter = AlignItems._('unsafe center');
  static const safeStart = AlignItems._('safe start');
  static const safeEnd = AlignItems._('safe end');
  static const unsafeStart = AlignItems._('unsafe start');
  static const unsafeEnd = AlignItems._('unsafe end');
  static const safeFlexStart = AlignItems._('safe flex-start');
  static const safeFlexEnd = AlignItems._('safe flex-end');
  static const unsafeFlexStart = AlignItems._('unsafe flex-start');
  static const unsafeFlexEnd = AlignItems._('unsafe flex-end');
  static const safeSelfStart = AlignItems._('safe self-start');
  static const safeSelfEnd = AlignItems._('safe self-end');
  static const unsafeSelfStart = AlignItems._('unsafe self-start');
  static const unsafeSelfEnd = AlignItems._('unsafe self-end');
  static const inherit = AlignItems._('inherit');
  static const initial = AlignItems._('initial');
  static const unset = AlignItems._('unset');
  static const revert = AlignItems._('revert');
  static const revertLayer = AlignItems._('revert-layer');
}
