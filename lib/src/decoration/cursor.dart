part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `cursor` style property.
///
/// [🇹🇷] `cursor` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `cursor` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cursor: Cursor.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Cursor extends PageDecorationValue {
  const Cursor._(super.value) : super._();
  static const auto = Cursor._('auto');
  static const defaultValue = Cursor._('default');
  static const none = Cursor._('none');
  static const contextMenu = Cursor._('context-menu');
  static const help = Cursor._('help');
  static const pointer = Cursor._('pointer');
  static const progress = Cursor._('progress');
  static const wait = Cursor._('wait');
  static const cell = Cursor._('cell');
  static const crosshair = Cursor._('crosshair');
  static const text = Cursor._('text');
  static const verticalText = Cursor._('vertical-text');
  static const alias = Cursor._('alias');
  static const copy = Cursor._('copy');
  static const move = Cursor._('move');
  static const noDrop = Cursor._('no-drop');
  static const notAllowed = Cursor._('not-allowed');
  static const eResize = Cursor._('e-resize');
  static const nResize = Cursor._('n-resize');
  static const neResize = Cursor._('ne-resize');
  static const nwResize = Cursor._('nw-resize');
  static const sResize = Cursor._('s-resize');
  static const seResize = Cursor._('se-resize');
  static const swResize = Cursor._('sw-resize');
  static const wResize = Cursor._('w-resize');
  static const ewResize = Cursor._('ew-resize');
  static const nsResize = Cursor._('ns-resize');
  static const neswResize = Cursor._('nesw-resize');
  static const nwseResize = Cursor._('nwse-resize');
  static const colResize = Cursor._('col-resize');
  static const rowResize = Cursor._('row-resize');
  static const allScroll = Cursor._('all-scroll');
  static const zoomIn = Cursor._('zoom-in');
  static const zoomOut = Cursor._('zoom-out');
  static const grab = Cursor._('grab');
  static const grabbing = Cursor._('grabbing');
  static const hand = Cursor._('hand');
  static const inherit = Cursor._('inherit');
  static const initial = Cursor._('initial');
  static const unset = Cursor._('unset');
  static const revert = Cursor._('revert');
  static const revertLayer = Cursor._('revert-layer');
}
