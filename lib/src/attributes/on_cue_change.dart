part of '../attributes.dart';

/// [🇬🇧] Typed DOM `cue-change` event handler attribute.
///
/// [🇹🇷] DOM `cue-change` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `cue-change` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onCueChange: HtmlOnCueChange((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnCueChange extends HtmlEventHandler {
  const HtmlOnCueChange(super.callback) : super._();
}
