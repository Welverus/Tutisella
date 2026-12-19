part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `view-transition-name` style property.
///
/// [🇹🇷] `view-transition-name` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `view-transition-name` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(viewTransitionName: ViewTransitionName.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ViewTransitionName extends PageDecorationValue {
  const ViewTransitionName._(super.value) : super._();
  static const none = ViewTransitionName._('none');
  static const matchElement = ViewTransitionName._('match-element');
  static const inherit = ViewTransitionName._('inherit');
  static const initial = ViewTransitionName._('initial');
  static const unset = ViewTransitionName._('unset');
  static const revert = ViewTransitionName._('revert');
  static const revertLayer = ViewTransitionName._('revert-layer');
}
