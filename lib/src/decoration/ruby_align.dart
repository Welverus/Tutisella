part of '../decoration.dart';

final class RubyAlign extends PageDecorationValue {
  const RubyAlign._(super.value) : super._();
  static const start = RubyAlign._('start');
  static const center = RubyAlign._('center');
  static const spaceBetween = RubyAlign._('space-between');
  static const spaceAround = RubyAlign._('space-around');
  static const inherit = RubyAlign._('inherit');
  static const initial = RubyAlign._('initial');
  static const unset = RubyAlign._('unset');
  static const revert = RubyAlign._('revert');
  static const revertLayer = RubyAlign._('revert-layer');
}
