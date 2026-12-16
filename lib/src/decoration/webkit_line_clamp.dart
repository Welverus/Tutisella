part of '../decoration.dart';

final class WebkitLineClamp extends PageDecorationValue {
  const WebkitLineClamp._(super.value) : super._();
  static const none = WebkitLineClamp._('none');
  static const inherit = WebkitLineClamp._('inherit');
  static const initial = WebkitLineClamp._('initial');
  static const unset = WebkitLineClamp._('unset');
  static const revert = WebkitLineClamp._('revert');
  static const revertLayer = WebkitLineClamp._('revert-layer');

  factory WebkitLineClamp.number(int value) =>
      WebkitLineClamp._(_cssNumber(value, integer: true));
}
