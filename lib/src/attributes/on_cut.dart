part of '../attributes.dart';

/// [🇬🇧] Typed DOM `cut` event handler attribute.
///
/// [🇹🇷] DOM `cut` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `cut` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onCut: HtmlOnCut((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnCut extends HtmlEventHandler {
  const HtmlOnCut(super.callback) : super._();
}
