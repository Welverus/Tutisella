part of '../attributes.dart';

/// [🇬🇧] Typed DOM `command` event handler attribute.
///
/// [🇹🇷] DOM `command` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `command` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onCommand: HtmlOnCommand((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnCommand extends HtmlEventHandler {
  const HtmlOnCommand(super.callback) : super._();
}
