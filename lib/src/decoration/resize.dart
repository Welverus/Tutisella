part of '../decoration.dart';

final class Resize extends PageDecorationValue {
  const Resize._(super.value) : super._();
  static const none = Resize._('none');
  static const both = Resize._('both');
  static const horizontal = Resize._('horizontal');
  static const vertical = Resize._('vertical');
  static const block = Resize._('block');
  static const inline = Resize._('inline');
  static const inherit = Resize._('inherit');
  static const initial = Resize._('initial');
  static const unset = Resize._('unset');
  static const revert = Resize._('revert');
  static const revertLayer = Resize._('revert-layer');
}
