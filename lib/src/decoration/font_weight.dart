part of '../decoration.dart';

final class FontWeight extends PageDecorationValue {
  const FontWeight._(super.value) : super._();
  static const normal = FontWeight._('normal');
  static const bold = FontWeight._('bold');
  static const bolder = FontWeight._('bolder');
  static const lighter = FontWeight._('lighter');
  static const inherit = FontWeight._('inherit');
  static const initial = FontWeight._('initial');
  static const unset = FontWeight._('unset');
  static const revert = FontWeight._('revert');
  static const revertLayer = FontWeight._('revert-layer');

  factory FontWeight.number(num value) =>
      FontWeight._(_cssNumber(value, min: 1, max: 1000));
}
