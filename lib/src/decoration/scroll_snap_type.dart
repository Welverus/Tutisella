part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-snap-type` style property.
///
/// [🇹🇷] `scroll-snap-type` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-snap-type` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollSnapType: ScrollSnapType.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollSnapType extends PageDecorationValue {
  const ScrollSnapType._(super.value) : super._();
  static const none = ScrollSnapType._('none');
  static const x = ScrollSnapType._('x');
  static const y = ScrollSnapType._('y');
  static const block = ScrollSnapType._('block');
  static const inline = ScrollSnapType._('inline');
  static const both = ScrollSnapType._('both');
  static const xMandatory = ScrollSnapType._('x mandatory');
  static const yMandatory = ScrollSnapType._('y mandatory');
  static const blockMandatory = ScrollSnapType._('block mandatory');
  static const inlineMandatory = ScrollSnapType._('inline mandatory');
  static const bothMandatory = ScrollSnapType._('both mandatory');
  static const xProximity = ScrollSnapType._('x proximity');
  static const yProximity = ScrollSnapType._('y proximity');
  static const blockProximity = ScrollSnapType._('block proximity');
  static const inlineProximity = ScrollSnapType._('inline proximity');
  static const bothProximity = ScrollSnapType._('both proximity');
  static const inherit = ScrollSnapType._('inherit');
  static const initial = ScrollSnapType._('initial');
  static const unset = ScrollSnapType._('unset');
  static const revert = ScrollSnapType._('revert');
  static const revertLayer = ScrollSnapType._('revert-layer');
}
