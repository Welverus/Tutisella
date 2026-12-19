part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `overlay` style property.
///
/// [🇹🇷] `overlay` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `overlay` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(overlay: Overlay.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Overlay extends PageDecorationValue {
  const Overlay._(super.value) : super._();
  static const none = Overlay._('none');
  static const auto = Overlay._('auto');
  static const inherit = Overlay._('inherit');
  static const initial = Overlay._('initial');
  static const unset = Overlay._('unset');
  static const revert = Overlay._('revert');
  static const revertLayer = Overlay._('revert-layer');
}
