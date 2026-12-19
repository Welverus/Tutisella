part of '../attributes.dart';

/// [🇬🇧] Typed HTML `item-scope` attribute value.
///
/// [🇹🇷] HTML `item-scope` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `item-scope` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(itemScope: HtmlItemScope(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlItemScope extends HtmlAttributeValue {
  const HtmlItemScope(bool super.value) : super._();
  static const yes = HtmlItemScope(true);
  static const no = HtmlItemScope(false);
}
