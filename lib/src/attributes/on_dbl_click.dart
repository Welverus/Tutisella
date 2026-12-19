part of '../attributes.dart';

/// [🇬🇧] Typed DOM `dbl-click` event handler attribute.
///
/// [🇹🇷] DOM `dbl-click` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `dbl-click` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onDblClick: HtmlOnDblClick((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnDblClick extends HtmlEventHandler {
  const HtmlOnDblClick(super.callback) : super._();
}
