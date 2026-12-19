part of '../attributes.dart';

/// [🇬🇧] Typed DOM `unload` event handler attribute.
///
/// [🇹🇷] DOM `unload` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `unload` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onUnload: HtmlOnUnload((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnUnload extends HtmlEventHandler {
  const HtmlOnUnload(super.callback) : super._();
}
