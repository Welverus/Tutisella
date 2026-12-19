part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `background-attachment` style property.
///
/// [🇹🇷] `background-attachment` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `background-attachment` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(backgroundAttachment: BackgroundAttachment.scroll)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BackgroundAttachment extends PageDecorationValue {
  const BackgroundAttachment._(super.value) : super._();
  static const scroll = BackgroundAttachment._('scroll');
  static const fixed = BackgroundAttachment._('fixed');
  static const local = BackgroundAttachment._('local');
  static const inherit = BackgroundAttachment._('inherit');
  static const initial = BackgroundAttachment._('initial');
  static const unset = BackgroundAttachment._('unset');
  static const revert = BackgroundAttachment._('revert');
  static const revertLayer = BackgroundAttachment._('revert-layer');
}
