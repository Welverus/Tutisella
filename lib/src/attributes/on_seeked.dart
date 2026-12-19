part of '../attributes.dart';

/// [🇬🇧] Typed DOM `seeked` event handler attribute.
///
/// [🇹🇷] DOM `seeked` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `seeked` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onSeeked: HtmlOnSeeked((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnSeeked extends HtmlEventHandler {
  const HtmlOnSeeked(super.callback) : super._();
}
