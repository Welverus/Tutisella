part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `place-self` style property.
///
/// [🇹🇷] `place-self` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `place-self` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(placeSelf: PlaceSelf.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PlaceSelf extends PageDecorationValue {
  const PlaceSelf._(super.value) : super._();
  static const auto = PlaceSelf._('auto');
  static const normal = PlaceSelf._('normal');
  static const stretch = PlaceSelf._('stretch');
  static const baseline = PlaceSelf._('baseline');
  static const center = PlaceSelf._('center');
  static const start = PlaceSelf._('start');
  static const end = PlaceSelf._('end');
  static const selfStart = PlaceSelf._('self-start');
  static const selfEnd = PlaceSelf._('self-end');
  static const flexStart = PlaceSelf._('flex-start');
  static const flexEnd = PlaceSelf._('flex-end');
  static const anchorCenter = PlaceSelf._('anchor-center');
  static const firstBaseline = PlaceSelf._('first baseline');
  static const lastBaseline = PlaceSelf._('last baseline');
  static const safeCenter = PlaceSelf._('safe center');
  static const unsafeCenter = PlaceSelf._('unsafe center');
  static const safeStart = PlaceSelf._('safe start');
  static const safeEnd = PlaceSelf._('safe end');
  static const unsafeStart = PlaceSelf._('unsafe start');
  static const unsafeEnd = PlaceSelf._('unsafe end');
  static const safeFlexStart = PlaceSelf._('safe flex-start');
  static const safeFlexEnd = PlaceSelf._('safe flex-end');
  static const unsafeFlexStart = PlaceSelf._('unsafe flex-start');
  static const unsafeFlexEnd = PlaceSelf._('unsafe flex-end');
  static const safeSelfStart = PlaceSelf._('safe self-start');
  static const safeSelfEnd = PlaceSelf._('safe self-end');
  static const unsafeSelfStart = PlaceSelf._('unsafe self-start');
  static const unsafeSelfEnd = PlaceSelf._('unsafe self-end');
  static const centerCenter = PlaceSelf._('center center');
  static const inherit = PlaceSelf._('inherit');
  static const initial = PlaceSelf._('initial');
  static const unset = PlaceSelf._('unset');
  static const revert = PlaceSelf._('revert');
  static const revertLayer = PlaceSelf._('revert-layer');
}
