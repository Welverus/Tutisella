part of '../attributes.dart';

/// [🇬🇧] Typed DOM `unhandled-rejection` event handler attribute.
///
/// [🇹🇷] DOM `unhandled-rejection` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `unhandled-rejection` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onUnhandledRejection: HtmlOnUnhandledRejection((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnUnhandledRejection extends HtmlEventHandler {
  const HtmlOnUnhandledRejection(super.callback) : super._();
}
