part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `position-try` style property.
///
/// [🇹🇷] `position-try` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `position-try` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(positionTry: PositionTry.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PositionTry extends PageDecorationValue {
  const PositionTry._(super.value) : super._();
  static const none = PositionTry._('none');
  static const flipBlock = PositionTry._('flip-block');
  static const flipInline = PositionTry._('flip-inline');
  static const flipStart = PositionTry._('flip-start');
  static const left = PositionTry._('left');
  static const center = PositionTry._('center');
  static const right = PositionTry._('right');
  static const spanLeft = PositionTry._('span-left');
  static const spanRight = PositionTry._('span-right');
  static const xStart = PositionTry._('x-start');
  static const xEnd = PositionTry._('x-end');
  static const spanXStart = PositionTry._('span-x-start');
  static const spanXEnd = PositionTry._('span-x-end');
  static const xSelfStart = PositionTry._('x-self-start');
  static const xSelfEnd = PositionTry._('x-self-end');
  static const spanXSelfStart = PositionTry._('span-x-self-start');
  static const spanXSelfEnd = PositionTry._('span-x-self-end');
  static const spanAll = PositionTry._('span-all');
  static const top = PositionTry._('top');
  static const bottom = PositionTry._('bottom');
  static const spanTop = PositionTry._('span-top');
  static const spanBottom = PositionTry._('span-bottom');
  static const yStart = PositionTry._('y-start');
  static const yEnd = PositionTry._('y-end');
  static const spanYStart = PositionTry._('span-y-start');
  static const spanYEnd = PositionTry._('span-y-end');
  static const ySelfStart = PositionTry._('y-self-start');
  static const ySelfEnd = PositionTry._('y-self-end');
  static const spanYSelfStart = PositionTry._('span-y-self-start');
  static const spanYSelfEnd = PositionTry._('span-y-self-end');
  static const blockStart = PositionTry._('block-start');
  static const blockEnd = PositionTry._('block-end');
  static const spanBlockStart = PositionTry._('span-block-start');
  static const spanBlockEnd = PositionTry._('span-block-end');
  static const inlineStart = PositionTry._('inline-start');
  static const inlineEnd = PositionTry._('inline-end');
  static const spanInlineStart = PositionTry._('span-inline-start');
  static const spanInlineEnd = PositionTry._('span-inline-end');
  static const selfBlockStart = PositionTry._('self-block-start');
  static const selfBlockEnd = PositionTry._('self-block-end');
  static const spanSelfBlockStart = PositionTry._('span-self-block-start');
  static const spanSelfBlockEnd = PositionTry._('span-self-block-end');
  static const selfInlineStart = PositionTry._('self-inline-start');
  static const selfInlineEnd = PositionTry._('self-inline-end');
  static const spanSelfInlineStart = PositionTry._('span-self-inline-start');
  static const spanSelfInlineEnd = PositionTry._('span-self-inline-end');
  static const start = PositionTry._('start');
  static const end = PositionTry._('end');
  static const spanStart = PositionTry._('span-start');
  static const spanEnd = PositionTry._('span-end');
  static const selfStart = PositionTry._('self-start');
  static const selfEnd = PositionTry._('self-end');
  static const spanSelfStart = PositionTry._('span-self-start');
  static const spanSelfEnd = PositionTry._('span-self-end');
  static const leftTop = PositionTry._('left top');
  static const leftBottom = PositionTry._('left bottom');
  static const rightTop = PositionTry._('right top');
  static const rightBottom = PositionTry._('right bottom');
  static const centerCenter = PositionTry._('center center');
  static const topLeft = PositionTry._('top left');
  static const topRight = PositionTry._('top right');
  static const bottomLeft = PositionTry._('bottom left');
  static const bottomRight = PositionTry._('bottom right');
  static const inherit = PositionTry._('inherit');
  static const initial = PositionTry._('initial');
  static const unset = PositionTry._('unset');
  static const revert = PositionTry._('revert');
  static const revertLayer = PositionTry._('revert-layer');
}
