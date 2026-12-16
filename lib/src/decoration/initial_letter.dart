part of '../decoration.dart';

final class InitialLetter extends PageDecorationValue {
  const InitialLetter._(super.value) : super._();
  static const normal = InitialLetter._('normal');
  static const inherit = InitialLetter._('inherit');
  static const initial = InitialLetter._('initial');
  static const unset = InitialLetter._('unset');
  static const revert = InitialLetter._('revert');
  static const revertLayer = InitialLetter._('revert-layer');

  factory InitialLetter.number(num value) => InitialLetter._(_cssNumber(value));
}
