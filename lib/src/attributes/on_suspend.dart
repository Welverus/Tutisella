part of '../attributes.dart';

/// [🇬🇧] Typed DOM `suspend` event handler attribute.
///
/// [🇹🇷] DOM `suspend` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `suspend` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onSuspend: HtmlOnSuspend((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnSuspend extends HtmlEventHandler {
  const HtmlOnSuspend(super.callback) : super._();
}
