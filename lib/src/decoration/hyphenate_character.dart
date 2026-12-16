part of '../decoration.dart';

final class HyphenateCharacter extends PageDecorationValue {
  const HyphenateCharacter._(super.value) : super._();
  static const auto = HyphenateCharacter._('auto');
  static const inherit = HyphenateCharacter._('inherit');
  static const initial = HyphenateCharacter._('initial');
  static const unset = HyphenateCharacter._('unset');
  static const revert = HyphenateCharacter._('revert');
  static const revertLayer = HyphenateCharacter._('revert-layer');
}
