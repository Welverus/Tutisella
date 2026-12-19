part of '../attributes.dart';

/// [🇬🇧] Typed DOM `before-unload` event handler attribute.
///
/// [🇹🇷] DOM `before-unload` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `before-unload` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onBeforeUnload: HtmlOnBeforeUnload((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnBeforeUnload extends HtmlEventHandler {
  const HtmlOnBeforeUnload(super.callback) : super._();
}
