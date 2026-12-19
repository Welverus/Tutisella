part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `position-try-order` style property.
///
/// [🇹🇷] `position-try-order` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `position-try-order` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(positionTryOrder: PositionTryOrder.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PositionTryOrder extends PageDecorationValue {
  const PositionTryOrder._(super.value) : super._();
  static const normal = PositionTryOrder._('normal');
  static const mostWidth = PositionTryOrder._('most-width');
  static const mostHeight = PositionTryOrder._('most-height');
  static const mostBlockSize = PositionTryOrder._('most-block-size');
  static const mostInlineSize = PositionTryOrder._('most-inline-size');
  static const inherit = PositionTryOrder._('inherit');
  static const initial = PositionTryOrder._('initial');
  static const unset = PositionTryOrder._('unset');
  static const revert = PositionTryOrder._('revert');
  static const revertLayer = PositionTryOrder._('revert-layer');
}
