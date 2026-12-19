part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `background-clip` style property.
///
/// [🇹🇷] `background-clip` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `background-clip` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(backgroundClip: BackgroundClip.contentBox)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BackgroundClip extends PageDecorationValue {
  const BackgroundClip._(super.value) : super._();
  static const contentBox = BackgroundClip._('content-box');
  static const paddingBox = BackgroundClip._('padding-box');
  static const borderBox = BackgroundClip._('border-box');
  static const borderArea = BackgroundClip._('border-area');
  static const text = BackgroundClip._('text');
  static const inherit = BackgroundClip._('inherit');
  static const initial = BackgroundClip._('initial');
  static const unset = BackgroundClip._('unset');
  static const revert = BackgroundClip._('revert');
  static const revertLayer = BackgroundClip._('revert-layer');
}
