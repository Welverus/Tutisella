part of '../attributes.dart';

/// [🇬🇧] Typed DOM `message-error` event handler attribute.
///
/// [🇹🇷] DOM `message-error` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `message-error` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onMessageError: HtmlOnMessageError((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnMessageError extends HtmlEventHandler {
  const HtmlOnMessageError(super.callback) : super._();
}
