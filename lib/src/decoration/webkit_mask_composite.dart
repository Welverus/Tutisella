part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-mask-composite` style property.
///
/// [🇹🇷] `webkit-mask-composite` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-mask-composite` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitMaskComposite: WebkitMaskComposite.clear)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitMaskComposite extends PageDecorationValue {
  const WebkitMaskComposite._(super.value) : super._();
  static const clear = WebkitMaskComposite._('clear');
  static const copy = WebkitMaskComposite._('copy');
  static const sourceOver = WebkitMaskComposite._('source-over');
  static const sourceIn = WebkitMaskComposite._('source-in');
  static const sourceOut = WebkitMaskComposite._('source-out');
  static const sourceAtop = WebkitMaskComposite._('source-atop');
  static const destinationOver = WebkitMaskComposite._('destination-over');
  static const destinationIn = WebkitMaskComposite._('destination-in');
  static const destinationOut = WebkitMaskComposite._('destination-out');
  static const destinationAtop = WebkitMaskComposite._('destination-atop');
  static const xor = WebkitMaskComposite._('xor');
  static const inherit = WebkitMaskComposite._('inherit');
  static const initial = WebkitMaskComposite._('initial');
  static const unset = WebkitMaskComposite._('unset');
  static const revert = WebkitMaskComposite._('revert');
  static const revertLayer = WebkitMaskComposite._('revert-layer');
}
