part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `ruby-position` style property.
///
/// [🇹🇷] `ruby-position` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `ruby-position` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(rubyPosition: RubyPosition.alternate)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class RubyPosition extends PageDecorationValue {
  const RubyPosition._(super.value) : super._();
  static const alternate = RubyPosition._('alternate');
  static const over = RubyPosition._('over');
  static const under = RubyPosition._('under');
  static const interCharacter = RubyPosition._('inter-character');
  static const inherit = RubyPosition._('inherit');
  static const initial = RubyPosition._('initial');
  static const unset = RubyPosition._('unset');
  static const revert = RubyPosition._('revert');
  static const revertLayer = RubyPosition._('revert-layer');
}
