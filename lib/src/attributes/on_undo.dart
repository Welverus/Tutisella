part of '../attributes.dart';

/// [🇬🇧] Typed DOM `undo` event handler attribute.
///
/// [🇹🇷] DOM `undo` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `undo` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onUndo: HtmlOnUndo((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnUndo extends HtmlEventHandler {
  const HtmlOnUndo(super.callback) : super._();
}
