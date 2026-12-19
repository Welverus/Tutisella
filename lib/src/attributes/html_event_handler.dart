part of '../attributes.dart';

/// [🇬🇧] Base wrapper for typed HTML DOM event attribute handlers such as [HtmlOnClick].
///
/// [🇹🇷] [HtmlOnClick] gibi tipli HTML DOM olay nitelik işleyicileri için temel sınıftır.
///
/// [🇮🇳] [HtmlOnClick] जैसे टाइप किए गए HTML DOM इवेंट हैंडलर के लिए आधार वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(onClick: HtmlOnClick((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
abstract class HtmlEventHandler {
  const HtmlEventHandler._(this.callback);
  final EventCallback callback;
}
