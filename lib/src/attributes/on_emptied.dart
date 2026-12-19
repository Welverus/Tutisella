part of '../attributes.dart';

/// [🇬🇧] Typed DOM `emptied` event handler attribute.
///
/// [🇹🇷] DOM `emptied` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `emptied` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onEmptied: HtmlOnEmptied((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnEmptied extends HtmlEventHandler {
  const HtmlOnEmptied(super.callback) : super._();
}
