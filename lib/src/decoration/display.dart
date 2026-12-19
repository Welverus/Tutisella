part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `display` style property.
///
/// [🇹🇷] `display` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `display` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(display: Display.block)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Display extends PageDecorationValue {
  const Display._(super.value) : super._();
  static const block = Display._('block');
  static const inline = Display._('inline');
  static const runIn = Display._('run-in');
  static const flow = Display._('flow');
  static const flowRoot = Display._('flow-root');
  static const table = Display._('table');
  static const flex = Display._('flex');
  static const grid = Display._('grid');
  static const ruby = Display._('ruby');
  static const listItem = Display._('list-item');
  static const tableRowGroup = Display._('table-row-group');
  static const tableHeaderGroup = Display._('table-header-group');
  static const tableFooterGroup = Display._('table-footer-group');
  static const tableRow = Display._('table-row');
  static const tableCell = Display._('table-cell');
  static const tableColumnGroup = Display._('table-column-group');
  static const tableColumn = Display._('table-column');
  static const tableCaption = Display._('table-caption');
  static const rubyBase = Display._('ruby-base');
  static const rubyText = Display._('ruby-text');
  static const rubyBaseContainer = Display._('ruby-base-container');
  static const rubyTextContainer = Display._('ruby-text-container');
  static const contents = Display._('contents');
  static const none = Display._('none');
  static const inlineBlock = Display._('inline-block');
  static const inlineListItem = Display._('inline-list-item');
  static const inlineTable = Display._('inline-table');
  static const inlineFlex = Display._('inline-flex');
  static const inlineGrid = Display._('inline-grid');
  static const inlineFlow = Display._('inline flow');
  static const inlineFlowRoot = Display._('inline flow-root');
  static const blockFlex = Display._('block flex');
  static const blockGrid = Display._('block grid');
  static const blockFlow = Display._('block flow');
  static const blockFlowRoot = Display._('block flow-root');
  static const inherit = Display._('inherit');
  static const initial = Display._('initial');
  static const unset = Display._('unset');
  static const revert = Display._('revert');
  static const revertLayer = Display._('revert-layer');
}
