part of '../attributes.dart';

/// [🇬🇧] Typed DOM `drag-over` event handler attribute.
///
/// [🇹🇷] DOM `drag-over` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `drag-over` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onDragOver: HtmlOnDragOver((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnDragOver extends HtmlEventHandler {
  const HtmlOnDragOver(super.callback) : super._();
}
