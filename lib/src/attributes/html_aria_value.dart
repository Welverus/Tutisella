part of '../attributes.dart';

/// [🇬🇧] Represents custom `aria-*` accessibility attribute values (`text`, `number`, or `boolean`).
///
/// [🇹🇷] Özel `aria-*` erişilebilirlik nitelik değerlerini (`text`, `number` veya `boolean`) temsil eder.
///
/// [🇮🇳] कस्टम `aria-*` एक्सेसिबिलिटी एट्रिब्यूट मान (`text`, `number` या `boolean`) को दर्शाता है।
///
/// Example:
/// ```dart
/// Attributes(ariaAttributes: {"label": const HtmlAriaValue.text("Menu")})
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaValue extends HtmlAttributeValue {
  const HtmlAriaValue.text(String super.value) : super._();
  HtmlAriaValue.number(num value) : super._(_htmlNumber(value));
  const HtmlAriaValue.boolean(bool value) : super._(value ? 'true' : 'false');
}
