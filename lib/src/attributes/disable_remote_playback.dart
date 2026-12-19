part of '../attributes.dart';

/// [🇬🇧] Typed HTML `disable-remote-playback` attribute value.
///
/// [🇹🇷] HTML `disable-remote-playback` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `disable-remote-playback` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(disableRemotePlayback: HtmlDisableRemotePlayback(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlDisableRemotePlayback extends HtmlAttributeValue {
  const HtmlDisableRemotePlayback(bool super.value) : super._();
  static const yes = HtmlDisableRemotePlayback(true);
  static const no = HtmlDisableRemotePlayback(false);
}
