part of '../attributes.dart';

/// [🇬🇧] Typed DOM `stalled` event handler attribute.
///
/// [🇹🇷] DOM `stalled` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `stalled` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onStalled: HtmlOnStalled((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnStalled extends HtmlEventHandler {
  const HtmlOnStalled(super.callback) : super._();
}
