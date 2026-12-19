part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `caption-side` style property.
///
/// [🇹🇷] `caption-side` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `caption-side` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(captionSide: CaptionSide.top)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CaptionSide extends PageDecorationValue {
  const CaptionSide._(super.value) : super._();
  static const top = CaptionSide._('top');
  static const bottom = CaptionSide._('bottom');
  static const inherit = CaptionSide._('inherit');
  static const initial = CaptionSide._('initial');
  static const unset = CaptionSide._('unset');
  static const revert = CaptionSide._('revert');
  static const revertLayer = CaptionSide._('revert-layer');
}
