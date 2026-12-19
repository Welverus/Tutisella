part of '../attributes.dart';

/// [🇬🇧] Typed DOM `security-policy-violation` event handler attribute.
///
/// [🇹🇷] DOM `security-policy-violation` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `security-policy-violation` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onSecurityPolicyViolation: HtmlOnSecurityPolicyViolation((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnSecurityPolicyViolation extends HtmlEventHandler {
  const HtmlOnSecurityPolicyViolation(super.callback) : super._();
}
