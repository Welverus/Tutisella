part of '../attributes.dart';

/// [🇬🇧] Typed DOM `load-start` event handler attribute.
///
/// [🇹🇷] DOM `load-start` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `load-start` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onLoadStart: HtmlOnLoadStart((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnLoadStart extends HtmlEventHandler {
  const HtmlOnLoadStart(super.callback) : super._();
}
