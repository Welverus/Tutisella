part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `position-anchor` style property.
///
/// [🇹🇷] `position-anchor` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `position-anchor` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(positionAnchor: PositionAnchor.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PositionAnchor extends PageDecorationValue {
  const PositionAnchor._(super.value) : super._();
  static const auto = PositionAnchor._('auto');
  static const none = PositionAnchor._('none');
  static const inherit = PositionAnchor._('inherit');
  static const initial = PositionAnchor._('initial');
  static const unset = PositionAnchor._('unset');
  static const revert = PositionAnchor._('revert');
  static const revertLayer = PositionAnchor._('revert-layer');
}
