part of '../attributes.dart';

/// [🇬🇧] Typed DOM `online` event handler attribute.
///
/// [🇹🇷] DOM `online` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `online` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onOnline: HtmlOnOnline((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnOnline extends HtmlEventHandler {
  const HtmlOnOnline(super.callback) : super._();
}
