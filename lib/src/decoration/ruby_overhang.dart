part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `ruby-overhang` style property.
///
/// [🇹🇷] `ruby-overhang` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `ruby-overhang` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(rubyOverhang: RubyOverhang.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class RubyOverhang extends PageDecorationValue {
  const RubyOverhang._(super.value) : super._();
  static const auto = RubyOverhang._('auto');
  static const none = RubyOverhang._('none');
  static const inherit = RubyOverhang._('inherit');
  static const initial = RubyOverhang._('initial');
  static const unset = RubyOverhang._('unset');
  static const revert = RubyOverhang._('revert');
  static const revertLayer = RubyOverhang._('revert-layer');
}
