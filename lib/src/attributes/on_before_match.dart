part of '../attributes.dart';

/// [🇬🇧] Typed DOM `before-match` event handler attribute.
///
/// [🇹🇷] DOM `before-match` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `before-match` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onBeforeMatch: HtmlOnBeforeMatch((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnBeforeMatch extends HtmlEventHandler {
  const HtmlOnBeforeMatch(super.callback) : super._();
}
