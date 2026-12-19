part of '../attributes.dart';

/// [🇬🇧] Typed DOM `pop-state` event handler attribute.
///
/// [🇹🇷] DOM `pop-state` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `pop-state` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPopState: HtmlOnPopState((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPopState extends HtmlEventHandler {
  const HtmlOnPopState(super.callback) : super._();
}
