part of '../attributes.dart';

/// [🇬🇧] Typed DOM `before-input` event handler attribute.
///
/// [🇹🇷] DOM `before-input` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `before-input` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onBeforeInput: HtmlOnBeforeInput((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnBeforeInput extends HtmlEventHandler {
  const HtmlOnBeforeInput(super.callback) : super._();
}
