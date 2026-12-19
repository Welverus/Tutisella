part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `position-try-fallbacks` style property.
///
/// [🇹🇷] `position-try-fallbacks` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `position-try-fallbacks` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(positionTryFallbacks: PositionTryFallbacks.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PositionTryFallbacks extends PageDecorationValue {
  const PositionTryFallbacks._(super.value) : super._();
  static const none = PositionTryFallbacks._('none');
  static const flipBlock = PositionTryFallbacks._('flip-block');
  static const flipInline = PositionTryFallbacks._('flip-inline');
  static const flipStart = PositionTryFallbacks._('flip-start');
  static const left = PositionTryFallbacks._('left');
  static const center = PositionTryFallbacks._('center');
  static const right = PositionTryFallbacks._('right');
  static const spanLeft = PositionTryFallbacks._('span-left');
  static const spanRight = PositionTryFallbacks._('span-right');
  static const xStart = PositionTryFallbacks._('x-start');
  static const xEnd = PositionTryFallbacks._('x-end');
  static const spanXStart = PositionTryFallbacks._('span-x-start');
  static const spanXEnd = PositionTryFallbacks._('span-x-end');
  static const xSelfStart = PositionTryFallbacks._('x-self-start');
  static const xSelfEnd = PositionTryFallbacks._('x-self-end');
  static const spanXSelfStart = PositionTryFallbacks._('span-x-self-start');
  static const spanXSelfEnd = PositionTryFallbacks._('span-x-self-end');
  static const spanAll = PositionTryFallbacks._('span-all');
  static const top = PositionTryFallbacks._('top');
  static const bottom = PositionTryFallbacks._('bottom');
  static const spanTop = PositionTryFallbacks._('span-top');
  static const spanBottom = PositionTryFallbacks._('span-bottom');
  static const yStart = PositionTryFallbacks._('y-start');
  static const yEnd = PositionTryFallbacks._('y-end');
  static const spanYStart = PositionTryFallbacks._('span-y-start');
  static const spanYEnd = PositionTryFallbacks._('span-y-end');
  static const ySelfStart = PositionTryFallbacks._('y-self-start');
  static const ySelfEnd = PositionTryFallbacks._('y-self-end');
  static const spanYSelfStart = PositionTryFallbacks._('span-y-self-start');
  static const spanYSelfEnd = PositionTryFallbacks._('span-y-self-end');
  static const blockStart = PositionTryFallbacks._('block-start');
  static const blockEnd = PositionTryFallbacks._('block-end');
  static const spanBlockStart = PositionTryFallbacks._('span-block-start');
  static const spanBlockEnd = PositionTryFallbacks._('span-block-end');
  static const inlineStart = PositionTryFallbacks._('inline-start');
  static const inlineEnd = PositionTryFallbacks._('inline-end');
  static const spanInlineStart = PositionTryFallbacks._('span-inline-start');
  static const spanInlineEnd = PositionTryFallbacks._('span-inline-end');
  static const selfBlockStart = PositionTryFallbacks._('self-block-start');
  static const selfBlockEnd = PositionTryFallbacks._('self-block-end');
  static const spanSelfBlockStart = PositionTryFallbacks._(
    'span-self-block-start',
  );
  static const spanSelfBlockEnd = PositionTryFallbacks._('span-self-block-end');
  static const selfInlineStart = PositionTryFallbacks._('self-inline-start');
  static const selfInlineEnd = PositionTryFallbacks._('self-inline-end');
  static const spanSelfInlineStart = PositionTryFallbacks._(
    'span-self-inline-start',
  );
  static const spanSelfInlineEnd = PositionTryFallbacks._(
    'span-self-inline-end',
  );
  static const start = PositionTryFallbacks._('start');
  static const end = PositionTryFallbacks._('end');
  static const spanStart = PositionTryFallbacks._('span-start');
  static const spanEnd = PositionTryFallbacks._('span-end');
  static const selfStart = PositionTryFallbacks._('self-start');
  static const selfEnd = PositionTryFallbacks._('self-end');
  static const spanSelfStart = PositionTryFallbacks._('span-self-start');
  static const spanSelfEnd = PositionTryFallbacks._('span-self-end');
  static const leftTop = PositionTryFallbacks._('left top');
  static const leftBottom = PositionTryFallbacks._('left bottom');
  static const rightTop = PositionTryFallbacks._('right top');
  static const rightBottom = PositionTryFallbacks._('right bottom');
  static const centerCenter = PositionTryFallbacks._('center center');
  static const topLeft = PositionTryFallbacks._('top left');
  static const topRight = PositionTryFallbacks._('top right');
  static const bottomLeft = PositionTryFallbacks._('bottom left');
  static const bottomRight = PositionTryFallbacks._('bottom right');
  static const inherit = PositionTryFallbacks._('inherit');
  static const initial = PositionTryFallbacks._('initial');
  static const unset = PositionTryFallbacks._('unset');
  static const revert = PositionTryFallbacks._('revert');
  static const revertLayer = PositionTryFallbacks._('revert-layer');
}
