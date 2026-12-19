part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `view-transition-class` style property.
///
/// [🇹🇷] `view-transition-class` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `view-transition-class` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(viewTransitionClass: ViewTransitionClass.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ViewTransitionClass extends PageDecorationValue {
  const ViewTransitionClass._(super.value) : super._();
  static const none = ViewTransitionClass._('none');
  static const inherit = ViewTransitionClass._('inherit');
  static const initial = ViewTransitionClass._('initial');
  static const unset = ViewTransitionClass._('unset');
  static const revert = ViewTransitionClass._('revert');
  static const revertLayer = ViewTransitionClass._('revert-layer');
}
