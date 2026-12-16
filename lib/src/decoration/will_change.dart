part of '../decoration.dart';

final class WillChange extends PageDecorationValue {
  const WillChange._(super.value) : super._();
  static const auto = WillChange._('auto');
  static const scrollPosition = WillChange._('scroll-position');
  static const contents = WillChange._('contents');
  static const inherit = WillChange._('inherit');
  static const initial = WillChange._('initial');
  static const unset = WillChange._('unset');
  static const revert = WillChange._('revert');
  static const revertLayer = WillChange._('revert-layer');
}
