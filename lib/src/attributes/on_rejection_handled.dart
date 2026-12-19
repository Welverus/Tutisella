part of '../attributes.dart';

/// [🇬🇧] Typed DOM `rejection-handled` event handler attribute.
///
/// [🇹🇷] DOM `rejection-handled` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `rejection-handled` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onRejectionHandled: HtmlOnRejectionHandled((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnRejectionHandled extends HtmlEventHandler {
  const HtmlOnRejectionHandled(super.callback) : super._();
}
