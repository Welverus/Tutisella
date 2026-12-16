part of '../decoration.dart';

final class MarkerStart extends PageDecorationValue {
  const MarkerStart._(super.value) : super._();
  static const none = MarkerStart._('none');
  static const inherit = MarkerStart._('inherit');
  static const initial = MarkerStart._('initial');
  static const unset = MarkerStart._('unset');
  static const revert = MarkerStart._('revert');
  static const revertLayer = MarkerStart._('revert-layer');

  factory MarkerStart.url(String url) => MarkerStart._(_cssUrl(url));
}
