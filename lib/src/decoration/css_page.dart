part of '../decoration.dart';

final class PageDecoration extends PageDecorationValue {
  const PageDecoration._(super.value) : super._();
  static const auto = PageDecoration._('auto');
  static const inherit = PageDecoration._('inherit');
  static const initial = PageDecoration._('initial');
  static const unset = PageDecoration._('unset');
  static const revert = PageDecoration._('revert');
  static const revertLayer = PageDecoration._('revert-layer');
}
