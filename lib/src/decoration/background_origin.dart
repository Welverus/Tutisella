part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `background-origin` style property.
///
/// [🇹🇷] `background-origin` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `background-origin` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(backgroundOrigin: BackgroundOrigin.contentBox)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BackgroundOrigin extends PageDecorationValue {
  const BackgroundOrigin._(super.value) : super._();
  static const contentBox = BackgroundOrigin._('content-box');
  static const paddingBox = BackgroundOrigin._('padding-box');
  static const borderBox = BackgroundOrigin._('border-box');
  static const inherit = BackgroundOrigin._('inherit');
  static const initial = BackgroundOrigin._('initial');
  static const unset = BackgroundOrigin._('unset');
  static const revert = BackgroundOrigin._('revert');
  static const revertLayer = BackgroundOrigin._('revert-layer');
}
