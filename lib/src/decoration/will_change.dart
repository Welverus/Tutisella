part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `will-change` style property.
///
/// [🇹🇷] `will-change` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `will-change` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(willChange: WillChange.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WillChange extends PageDecorationValue {
  const WillChange._(super.value) : super._();
  static const auto = WillChange._('auto');
  static const scrollPosition = WillChange._('scroll-position');
  static const contents = WillChange._('contents');
  static const inherit = WillChange._('inherit');
  static const initial = WillChange._('initial');
  static const unset = WillChange._('unset');
  static const revert = WillChange._('revert');
  static const revertLayer = WillChange._('revert-layer');
}
