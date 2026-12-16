part of '../decoration.dart';

final class Caret extends PageDecorationValue {
  const Caret._(super.value) : super._();
  static const auto = Caret._('auto');
  static const manual = Caret._('manual');
  static const bar = Caret._('bar');
  static const block = Caret._('block');
  static const underscore = Caret._('underscore');
  static const inherit = Caret._('inherit');
  static const initial = Caret._('initial');
  static const unset = Caret._('unset');
  static const revert = Caret._('revert');
  static const revertLayer = Caret._('revert-layer');
}
