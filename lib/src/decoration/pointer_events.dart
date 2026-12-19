part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `pointer-events` style property.
///
/// [🇹🇷] `pointer-events` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `pointer-events` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(pointerEvents: PointerEvents.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PointerEvents extends PageDecorationValue {
  const PointerEvents._(super.value) : super._();
  static const auto = PointerEvents._('auto');
  static const none = PointerEvents._('none');
  static const visiblePainted = PointerEvents._('visiblePainted');
  static const visibleFill = PointerEvents._('visibleFill');
  static const visibleStroke = PointerEvents._('visibleStroke');
  static const visible = PointerEvents._('visible');
  static const painted = PointerEvents._('painted');
  static const fill = PointerEvents._('fill');
  static const stroke = PointerEvents._('stroke');
  static const all = PointerEvents._('all');
  static const inherit = PointerEvents._('inherit');
  static const initial = PointerEvents._('initial');
  static const unset = PointerEvents._('unset');
  static const revert = PointerEvents._('revert');
  static const revertLayer = PointerEvents._('revert-layer');
}
