part of '../decoration.dart';

final class Quotes extends PageDecorationValue {
  const Quotes._(super.value) : super._();
  static const none = Quotes._('none');
  static const auto = Quotes._('auto');
  static const inherit = Quotes._('inherit');
  static const initial = Quotes._('initial');
  static const unset = Quotes._('unset');
  static const revert = Quotes._('revert');
  static const revertLayer = Quotes._('revert-layer');
}
