part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `align-content` style property.
///
/// [🇹🇷] `align-content` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `align-content` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(alignContent: AlignContent.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AlignContent extends PageDecorationValue {
  const AlignContent._(super.value) : super._();
  static const normal = AlignContent._('normal');
  static const baseline = AlignContent._('baseline');
  static const spaceBetween = AlignContent._('space-between');
  static const spaceAround = AlignContent._('space-around');
  static const spaceEvenly = AlignContent._('space-evenly');
  static const stretch = AlignContent._('stretch');
  static const center = AlignContent._('center');
  static const start = AlignContent._('start');
  static const end = AlignContent._('end');
  static const flexStart = AlignContent._('flex-start');
  static const flexEnd = AlignContent._('flex-end');
  static const firstBaseline = AlignContent._('first baseline');
  static const lastBaseline = AlignContent._('last baseline');
  static const safeCenter = AlignContent._('safe center');
  static const unsafeCenter = AlignContent._('unsafe center');
  static const safeStart = AlignContent._('safe start');
  static const safeEnd = AlignContent._('safe end');
  static const unsafeStart = AlignContent._('unsafe start');
  static const unsafeEnd = AlignContent._('unsafe end');
  static const safeFlexStart = AlignContent._('safe flex-start');
  static const safeFlexEnd = AlignContent._('safe flex-end');
  static const unsafeFlexStart = AlignContent._('unsafe flex-start');
  static const unsafeFlexEnd = AlignContent._('unsafe flex-end');
  static const inherit = AlignContent._('inherit');
  static const initial = AlignContent._('initial');
  static const unset = AlignContent._('unset');
  static const revert = AlignContent._('revert');
  static const revertLayer = AlignContent._('revert-layer');
}
