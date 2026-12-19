part of '../attributes.dart';

/// [🇬🇧] Typed DOM `before-toggle` event handler attribute.
///
/// [🇹🇷] DOM `before-toggle` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `before-toggle` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onBeforeToggle: HtmlOnBeforeToggle((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnBeforeToggle extends HtmlEventHandler {
  const HtmlOnBeforeToggle(super.callback) : super._();
}
