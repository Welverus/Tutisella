part of '../decoration.dart';

final class Container extends PageDecorationValue {
  const Container._(super.value) : super._();
  static const none = Container._('none');
  static const normal = Container._('normal');
  static const size = Container._('size');
  static const inlineSize = Container._('inline-size');
  static const inherit = Container._('inherit');
  static const initial = Container._('initial');
  static const unset = Container._('unset');
  static const revert = Container._('revert');
  static const revertLayer = Container._('revert-layer');
}
