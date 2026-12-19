part of '../attributes.dart';

/// [🇬🇧] Typed DOM `drag-enter` event handler attribute.
///
/// [🇹🇷] DOM `drag-enter` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `drag-enter` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onDragEnter: HtmlOnDragEnter((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnDragEnter extends HtmlEventHandler {
  const HtmlOnDragEnter(super.callback) : super._();
}
