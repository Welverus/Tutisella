part of '../attributes.dart';

/// [🇬🇧] Typed DOM `time-update` event handler attribute.
///
/// [🇹🇷] DOM `time-update` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `time-update` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onTimeUpdate: HtmlOnTimeUpdate((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnTimeUpdate extends HtmlEventHandler {
  const HtmlOnTimeUpdate(super.callback) : super._();
}
