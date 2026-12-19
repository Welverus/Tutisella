part of '../attributes.dart';

/// [🇬🇧] Typed DOM `context-menu` event handler attribute.
///
/// [🇹🇷] DOM `context-menu` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `context-menu` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onContextMenu: HtmlOnContextMenu((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnContextMenu extends HtmlEventHandler {
  const HtmlOnContextMenu(super.callback) : super._();
}
