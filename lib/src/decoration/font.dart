part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font` style property.
///
/// [🇹🇷] `font` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(font: Font.caption)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Font extends PageDecorationValue {
  const Font._(super.value) : super._();
  static const caption = Font._('caption');
  static const icon = Font._('icon');
  static const menu = Font._('menu');
  static const messageBox = Font._('message-box');
  static const smallCaption = Font._('small-caption');
  static const statusBar = Font._('status-bar');
  static const inherit = Font._('inherit');
  static const initial = Font._('initial');
  static const unset = Font._('unset');
  static const revert = Font._('revert');
  static const revertLayer = Font._('revert-layer');
}
