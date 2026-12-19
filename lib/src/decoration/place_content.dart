part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `place-content` style property.
///
/// [🇹🇷] `place-content` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `place-content` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(placeContent: PlaceContent.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PlaceContent extends PageDecorationValue {
  const PlaceContent._(super.value) : super._();
  static const normal = PlaceContent._('normal');
  static const baseline = PlaceContent._('baseline');
  static const spaceBetween = PlaceContent._('space-between');
  static const spaceAround = PlaceContent._('space-around');
  static const spaceEvenly = PlaceContent._('space-evenly');
  static const stretch = PlaceContent._('stretch');
  static const center = PlaceContent._('center');
  static const start = PlaceContent._('start');
  static const end = PlaceContent._('end');
  static const flexStart = PlaceContent._('flex-start');
  static const flexEnd = PlaceContent._('flex-end');
  static const firstBaseline = PlaceContent._('first baseline');
  static const lastBaseline = PlaceContent._('last baseline');
  static const safeCenter = PlaceContent._('safe center');
  static const unsafeCenter = PlaceContent._('unsafe center');
  static const safeStart = PlaceContent._('safe start');
  static const safeEnd = PlaceContent._('safe end');
  static const unsafeStart = PlaceContent._('unsafe start');
  static const unsafeEnd = PlaceContent._('unsafe end');
  static const safeFlexStart = PlaceContent._('safe flex-start');
  static const safeFlexEnd = PlaceContent._('safe flex-end');
  static const unsafeFlexStart = PlaceContent._('unsafe flex-start');
  static const unsafeFlexEnd = PlaceContent._('unsafe flex-end');
  static const centerCenter = PlaceContent._('center center');
  static const inherit = PlaceContent._('inherit');
  static const initial = PlaceContent._('initial');
  static const unset = PlaceContent._('unset');
  static const revert = PlaceContent._('revert');
  static const revertLayer = PlaceContent._('revert-layer');
}
