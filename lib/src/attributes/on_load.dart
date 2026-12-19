part of '../attributes.dart';

/// [🇬🇧] Typed DOM `load` event handler attribute.
///
/// [🇹🇷] DOM `load` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `load` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onLoad: HtmlOnLoad((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnLoad extends HtmlEventHandler {
  const HtmlOnLoad(super.callback) : super._();
}
