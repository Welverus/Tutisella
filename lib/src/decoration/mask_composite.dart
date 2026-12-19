part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `mask-composite` style property.
///
/// [🇹🇷] `mask-composite` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `mask-composite` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maskComposite: MaskComposite.add)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaskComposite extends PageDecorationValue {
  const MaskComposite._(super.value) : super._();
  static const add = MaskComposite._('add');
  static const subtract = MaskComposite._('subtract');
  static const intersect = MaskComposite._('intersect');
  static const exclude = MaskComposite._('exclude');
  static const inherit = MaskComposite._('inherit');
  static const initial = MaskComposite._('initial');
  static const unset = MaskComposite._('unset');
  static const revert = MaskComposite._('revert');
  static const revertLayer = MaskComposite._('revert-layer');
}
