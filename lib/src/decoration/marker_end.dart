part of '../decoration.dart';

final class MarkerEnd extends PageDecorationValue {
  const MarkerEnd._(super.value) : super._();
  static const none = MarkerEnd._('none');
  static const inherit = MarkerEnd._('inherit');
  static const initial = MarkerEnd._('initial');
  static const unset = MarkerEnd._('unset');
  static const revert = MarkerEnd._('revert');
  static const revertLayer = MarkerEnd._('revert-layer');

  factory MarkerEnd.url(String url) => MarkerEnd._(_cssUrl(url));
}
