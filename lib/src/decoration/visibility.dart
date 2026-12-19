part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `visibility` style property.
///
/// [🇹🇷] `visibility` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `visibility` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(visibility: Visibility.visible)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Visibility extends PageDecorationValue {
  const Visibility._(super.value) : super._();
  static const visible = Visibility._('visible');
  static const hidden = Visibility._('hidden');
  static const collapse = Visibility._('collapse');
  static const inherit = Visibility._('inherit');
  static const initial = Visibility._('initial');
  static const unset = Visibility._('unset');
  static const revert = Visibility._('revert');
  static const revertLayer = Visibility._('revert-layer');
}
