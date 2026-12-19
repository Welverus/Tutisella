part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `place-items` style property.
///
/// [🇹🇷] `place-items` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `place-items` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(placeItems: PlaceItems.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PlaceItems extends PageDecorationValue {
  const PlaceItems._(super.value) : super._();
  static const normal = PlaceItems._('normal');
  static const stretch = PlaceItems._('stretch');
  static const baseline = PlaceItems._('baseline');
  static const center = PlaceItems._('center');
  static const start = PlaceItems._('start');
  static const end = PlaceItems._('end');
  static const selfStart = PlaceItems._('self-start');
  static const selfEnd = PlaceItems._('self-end');
  static const flexStart = PlaceItems._('flex-start');
  static const flexEnd = PlaceItems._('flex-end');
  static const anchorCenter = PlaceItems._('anchor-center');
  static const firstBaseline = PlaceItems._('first baseline');
  static const lastBaseline = PlaceItems._('last baseline');
  static const safeCenter = PlaceItems._('safe center');
  static const unsafeCenter = PlaceItems._('unsafe center');
  static const safeStart = PlaceItems._('safe start');
  static const safeEnd = PlaceItems._('safe end');
  static const unsafeStart = PlaceItems._('unsafe start');
  static const unsafeEnd = PlaceItems._('unsafe end');
  static const safeFlexStart = PlaceItems._('safe flex-start');
  static const safeFlexEnd = PlaceItems._('safe flex-end');
  static const unsafeFlexStart = PlaceItems._('unsafe flex-start');
  static const unsafeFlexEnd = PlaceItems._('unsafe flex-end');
  static const safeSelfStart = PlaceItems._('safe self-start');
  static const safeSelfEnd = PlaceItems._('safe self-end');
  static const unsafeSelfStart = PlaceItems._('unsafe self-start');
  static const unsafeSelfEnd = PlaceItems._('unsafe self-end');
  static const centerCenter = PlaceItems._('center center');
  static const inherit = PlaceItems._('inherit');
  static const initial = PlaceItems._('initial');
  static const unset = PlaceItems._('unset');
  static const revert = PlaceItems._('revert');
  static const revertLayer = PlaceItems._('revert-layer');
}
