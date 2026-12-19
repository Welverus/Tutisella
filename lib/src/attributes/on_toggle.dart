part of '../attributes.dart';

/// [🇬🇧] Typed DOM `toggle` event handler attribute.
///
/// [🇹🇷] DOM `toggle` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `toggle` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onToggle: HtmlOnToggle((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnToggle extends HtmlEventHandler {
  const HtmlOnToggle(super.callback) : super._();
}
