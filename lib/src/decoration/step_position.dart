part of '../decoration.dart';

final class StepPosition extends PageDecorationValue {
  const StepPosition._(super.value) : super._();
  static const start = StepPosition._('start');
  static const end = StepPosition._('end');
  static const jumpStart = StepPosition._('jump-start');
  static const jumpEnd = StepPosition._('jump-end');
  static const jumpNone = StepPosition._('jump-none');
  static const jumpBoth = StepPosition._('jump-both');
}
