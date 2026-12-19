part of '../attributes.dart';

/// [🇬🇧] Typed DOM `paste` event handler attribute.
///
/// [🇹🇷] DOM `paste` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `paste` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPaste: HtmlOnPaste((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPaste extends HtmlEventHandler {
  const HtmlOnPaste(super.callback) : super._();
}
