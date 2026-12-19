part of '../attributes.dart';

/// [🇬🇧] Typed HTML `disable-picture-in-picture` attribute value.
///
/// [🇹🇷] HTML `disable-picture-in-picture` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `disable-picture-in-picture` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(disablePictureInPicture: HtmlDisablePictureInPicture(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlDisablePictureInPicture extends HtmlAttributeValue {
  const HtmlDisablePictureInPicture(bool super.value) : super._();
  static const yes = HtmlDisablePictureInPicture(true);
  static const no = HtmlDisablePictureInPicture(false);
}
