part of '../attributes.dart';

/// [🇬🇧] Typed HTML `popover-target-action` attribute value.
///
/// [🇹🇷] HTML `popover-target-action` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `popover-target-action` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(popoverTargetAction: HtmlPopoverTargetAction.hide)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlPopoverTargetAction extends HtmlAttributeValue {
  const HtmlPopoverTargetAction._(super.value) : super._();
  static const hide = HtmlPopoverTargetAction._("hide");
  static const show = HtmlPopoverTargetAction._("show");
  static const toggle = HtmlPopoverTargetAction._("toggle");
}
