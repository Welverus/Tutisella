part of '../attributes.dart';

/// [🇬🇧] Typed HTML `command` attribute value.
///
/// [🇹🇷] HTML `command` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `command` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(command: HtmlCommand("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlCommand extends HtmlAttributeValue {
  const HtmlCommand(String super.value) : super._();
  static const close = HtmlCommand("close");
  static const hidePopover = HtmlCommand("hide-popover");
  static const requestClose = HtmlCommand("request-close");
  static const showModal = HtmlCommand("show-modal");
  static const showPopover = HtmlCommand("show-popover");
  static const togglePopover = HtmlCommand("toggle-popover");
}
