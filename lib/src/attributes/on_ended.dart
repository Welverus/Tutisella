part of '../attributes.dart';

/// [🇬🇧] Typed DOM `ended` event handler attribute.
///
/// [🇹🇷] DOM `ended` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `ended` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onEnded: HtmlOnEnded((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnEnded extends HtmlEventHandler {
  const HtmlOnEnded(super.callback) : super._();
}
