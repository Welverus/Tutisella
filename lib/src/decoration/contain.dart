part of '../decoration.dart';

final class Contain extends PageDecorationValue {
  const Contain._(super.value) : super._();
  static const none = Contain._('none');
  static const strict = Contain._('strict');
  static const content = Contain._('content');
  static const size = Contain._('size');
  static const inlineSize = Contain._('inline-size');
  static const layout = Contain._('layout');
  static const style = Contain._('style');
  static const paint = Contain._('paint');
  static const inherit = Contain._('inherit');
  static const initial = Contain._('initial');
  static const unset = Contain._('unset');
  static const revert = Contain._('revert');
  static const revertLayer = Contain._('revert-layer');
}
