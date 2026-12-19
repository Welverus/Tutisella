part of '../attributes.dart';

/// [🇬🇧] Typed DOM `context-lost` event handler attribute.
///
/// [🇹🇷] DOM `context-lost` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `context-lost` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onContextLost: HtmlOnContextLost((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnContextLost extends HtmlEventHandler {
  const HtmlOnContextLost(super.callback) : super._();
}
