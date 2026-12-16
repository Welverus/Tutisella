part of '../decoration.dart';

final class ObjectViewBox extends PageDecorationValue {
  const ObjectViewBox._(super.value) : super._();
  static const none = ObjectViewBox._('none');
  static const inherit = ObjectViewBox._('inherit');
  static const initial = ObjectViewBox._('initial');
  static const unset = ObjectViewBox._('unset');
  static const revert = ObjectViewBox._('revert');
  static const revertLayer = ObjectViewBox._('revert-layer');
}
