part of '../attributes.dart';

/// [🇬🇧] Typed DOM `aux-click` event handler attribute.
///
/// [🇹🇷] DOM `aux-click` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `aux-click` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onAuxClick: HtmlOnAuxClick((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnAuxClick extends HtmlEventHandler {
  const HtmlOnAuxClick(super.callback) : super._();
}
