part of '../attributes.dart';

/// [🇬🇧] Typed DOM `waiting` event handler attribute.
///
/// [🇹🇷] DOM `waiting` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `waiting` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onWaiting: HtmlOnWaiting((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnWaiting extends HtmlEventHandler {
  const HtmlOnWaiting(super.callback) : super._();
}
