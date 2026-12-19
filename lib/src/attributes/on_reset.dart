part of '../attributes.dart';

/// [🇬🇧] Typed DOM `reset` event handler attribute.
///
/// [🇹🇷] DOM `reset` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `reset` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onReset: HtmlOnReset((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnReset extends HtmlEventHandler {
  const HtmlOnReset(super.callback) : super._();
}
