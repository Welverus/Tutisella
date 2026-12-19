part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `position-area` style property.
///
/// [🇹🇷] `position-area` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `position-area` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(positionArea: PositionArea.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PositionArea extends PageDecorationValue {
  const PositionArea._(super.value) : super._();
  static const none = PositionArea._('none');
  static const left = PositionArea._('left');
  static const center = PositionArea._('center');
  static const right = PositionArea._('right');
  static const spanLeft = PositionArea._('span-left');
  static const spanRight = PositionArea._('span-right');
  static const xStart = PositionArea._('x-start');
  static const xEnd = PositionArea._('x-end');
  static const spanXStart = PositionArea._('span-x-start');
  static const spanXEnd = PositionArea._('span-x-end');
  static const xSelfStart = PositionArea._('x-self-start');
  static const xSelfEnd = PositionArea._('x-self-end');
  static const spanXSelfStart = PositionArea._('span-x-self-start');
  static const spanXSelfEnd = PositionArea._('span-x-self-end');
  static const spanAll = PositionArea._('span-all');
  static const top = PositionArea._('top');
  static const bottom = PositionArea._('bottom');
  static const spanTop = PositionArea._('span-top');
  static const spanBottom = PositionArea._('span-bottom');
  static const yStart = PositionArea._('y-start');
  static const yEnd = PositionArea._('y-end');
  static const spanYStart = PositionArea._('span-y-start');
  static const spanYEnd = PositionArea._('span-y-end');
  static const ySelfStart = PositionArea._('y-self-start');
  static const ySelfEnd = PositionArea._('y-self-end');
  static const spanYSelfStart = PositionArea._('span-y-self-start');
  static const spanYSelfEnd = PositionArea._('span-y-self-end');
  static const blockStart = PositionArea._('block-start');
  static const blockEnd = PositionArea._('block-end');
  static const spanBlockStart = PositionArea._('span-block-start');
  static const spanBlockEnd = PositionArea._('span-block-end');
  static const inlineStart = PositionArea._('inline-start');
  static const inlineEnd = PositionArea._('inline-end');
  static const spanInlineStart = PositionArea._('span-inline-start');
  static const spanInlineEnd = PositionArea._('span-inline-end');
  static const selfBlockStart = PositionArea._('self-block-start');
  static const selfBlockEnd = PositionArea._('self-block-end');
  static const spanSelfBlockStart = PositionArea._('span-self-block-start');
  static const spanSelfBlockEnd = PositionArea._('span-self-block-end');
  static const selfInlineStart = PositionArea._('self-inline-start');
  static const selfInlineEnd = PositionArea._('self-inline-end');
  static const spanSelfInlineStart = PositionArea._('span-self-inline-start');
  static const spanSelfInlineEnd = PositionArea._('span-self-inline-end');
  static const start = PositionArea._('start');
  static const end = PositionArea._('end');
  static const spanStart = PositionArea._('span-start');
  static const spanEnd = PositionArea._('span-end');
  static const selfStart = PositionArea._('self-start');
  static const selfEnd = PositionArea._('self-end');
  static const spanSelfStart = PositionArea._('span-self-start');
  static const spanSelfEnd = PositionArea._('span-self-end');
  static const leftTop = PositionArea._('left top');
  static const leftBottom = PositionArea._('left bottom');
  static const rightTop = PositionArea._('right top');
  static const rightBottom = PositionArea._('right bottom');
  static const centerCenter = PositionArea._('center center');
  static const topLeft = PositionArea._('top left');
  static const topRight = PositionArea._('top right');
  static const bottomLeft = PositionArea._('bottom left');
  static const bottomRight = PositionArea._('bottom right');
  static const inherit = PositionArea._('inherit');
  static const initial = PositionArea._('initial');
  static const unset = PositionArea._('unset');
  static const revert = PositionArea._('revert');
  static const revertLayer = PositionArea._('revert-layer');
}
