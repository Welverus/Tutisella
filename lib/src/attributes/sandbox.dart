part of '../attributes.dart';

/// [🇬🇧] Typed HTML `sandbox` attribute value.
///
/// [🇹🇷] HTML `sandbox` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `sandbox` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(sandbox: HtmlSandbox.allowDownloads)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlSandbox extends HtmlAttributeValue {
  const HtmlSandbox._(super.value) : super._();
  static const allowDownloads = HtmlSandbox._("allow-downloads");
  static const allowForms = HtmlSandbox._("allow-forms");
  static const allowModals = HtmlSandbox._("allow-modals");
  static const allowOrientationLock = HtmlSandbox._("allow-orientation-lock");
  static const allowPointerLock = HtmlSandbox._("allow-pointer-lock");
  static const allowPopups = HtmlSandbox._("allow-popups");
  static const allowPopupsToEscapeSandbox = HtmlSandbox._(
    "allow-popups-to-escape-sandbox",
  );
  static const allowPresentation = HtmlSandbox._("allow-presentation");
  static const allowSameOrigin = HtmlSandbox._("allow-same-origin");
  static const allowScripts = HtmlSandbox._("allow-scripts");
  static const allowStorageAccessByUserActivation = HtmlSandbox._(
    "allow-storage-access-by-user-activation",
  );
  static const allowTopNavigation = HtmlSandbox._("allow-top-navigation");
  static const allowTopNavigationByUserActivation = HtmlSandbox._(
    "allow-top-navigation-by-user-activation",
  );
  static const allowTopNavigationToCustomProtocols = HtmlSandbox._(
    "allow-top-navigation-to-custom-protocols",
  );
  factory HtmlSandbox.combine(List<HtmlSandbox> values) =>
      HtmlSandbox._(values.map((value) => value.value.toString()).join(" "));
  static const empty = HtmlSandbox._("");
}
