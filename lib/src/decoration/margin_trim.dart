part of '../decoration.dart';

final class MarginTrim extends PageDecorationValue {
  const MarginTrim._(super.value) : super._();
  static const none = MarginTrim._('none');
  static const inFlow = MarginTrim._('in-flow');
  static const all = MarginTrim._('all');
  static const inherit = MarginTrim._('inherit');
  static const initial = MarginTrim._('initial');
  static const unset = MarginTrim._('unset');
  static const revert = MarginTrim._('revert');
  static const revertLayer = MarginTrim._('revert-layer');
}
