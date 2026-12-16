part of '../decoration.dart';

final class MarkerMid extends PageDecorationValue {
  const MarkerMid._(super.value) : super._();
  static const none = MarkerMid._('none');
  static const inherit = MarkerMid._('inherit');
  static const initial = MarkerMid._('initial');
  static const unset = MarkerMid._('unset');
  static const revert = MarkerMid._('revert');
  static const revertLayer = MarkerMid._('revert-layer');

  factory MarkerMid.url(String url) => MarkerMid._(_cssUrl(url));
}
