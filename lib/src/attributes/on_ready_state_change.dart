part of '../attributes.dart';

/// [🇬🇧] Typed DOM `ready-state-change` event handler attribute.
///
/// [🇹🇷] DOM `ready-state-change` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `ready-state-change` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onReadyStateChange: HtmlOnReadyStateChange((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnReadyStateChange extends HtmlEventHandler {
  const HtmlOnReadyStateChange(super.callback) : super._();
}
