part of '../attributes.dart';

/// [🇬🇧] Typed DOM `error` event handler attribute.
///
/// [🇹🇷] DOM `error` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `error` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onError: HtmlOnError((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnError extends HtmlEventHandler {
  const HtmlOnError(super.callback) : super._();
}
