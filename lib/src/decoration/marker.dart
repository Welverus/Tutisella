part of '../decoration.dart';

final class Marker extends PageDecorationValue {
  const Marker._(super.value) : super._();
  static const none = Marker._('none');
  static const inherit = Marker._('inherit');
  static const initial = Marker._('initial');
  static const unset = Marker._('unset');
  static const revert = Marker._('revert');
  static const revertLayer = Marker._('revert-layer');

  factory Marker.url(String url) => Marker._(_cssUrl(url));
}
