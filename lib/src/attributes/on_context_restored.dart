part of '../attributes.dart';

/// [🇬🇧] Typed DOM `context-restored` event handler attribute.
///
/// [🇹🇷] DOM `context-restored` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `context-restored` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onContextRestored: HtmlOnContextRestored((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnContextRestored extends HtmlEventHandler {
  const HtmlOnContextRestored(super.callback) : super._();
}
