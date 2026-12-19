part of '../attributes.dart';

/// [🇬🇧] Typed DOM `submit` event handler attribute.
///
/// [🇹🇷] DOM `submit` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `submit` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onSubmit: HtmlOnSubmit((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnSubmit extends HtmlEventHandler {
  const HtmlOnSubmit(super.callback) : super._();
}
