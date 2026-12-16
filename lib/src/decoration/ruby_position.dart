part of '../decoration.dart';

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
