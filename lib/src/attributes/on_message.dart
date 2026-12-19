part of '../attributes.dart';

/// [🇬🇧] Typed DOM `message` event handler attribute.
///
/// [🇹🇷] DOM `message` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `message` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onMessage: HtmlOnMessage((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnMessage extends HtmlEventHandler {
  const HtmlOnMessage(super.callback) : super._();
}
