part of '../attributes.dart';

/// [🇬🇧] Typed DOM `input` event handler attribute.
///
/// [🇹🇷] DOM `input` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `input` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onInput: HtmlOnInput((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnInput extends HtmlEventHandler {
  const HtmlOnInput(super.callback) : super._();
}
