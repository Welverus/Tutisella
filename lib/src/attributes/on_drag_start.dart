part of '../attributes.dart';

/// [🇬🇧] Typed DOM `drag-start` event handler attribute.
///
/// [🇹🇷] DOM `drag-start` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `drag-start` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onDragStart: HtmlOnDragStart((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnDragStart extends HtmlEventHandler {
  const HtmlOnDragStart(super.callback) : super._();
}
