part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-user-select` style property.
///
/// [🇹🇷] `webkit-user-select` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-user-select` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitUserSelect: WebkitUserSelect.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitUserSelect extends PageDecorationValue {
  const WebkitUserSelect._(super.value) : super._();
  static const auto = WebkitUserSelect._('auto');
  static const none = WebkitUserSelect._('none');
  static const text = WebkitUserSelect._('text');
  static const all = WebkitUserSelect._('all');
  static const inherit = WebkitUserSelect._('inherit');
  static const initial = WebkitUserSelect._('initial');
  static const unset = WebkitUserSelect._('unset');
  static const revert = WebkitUserSelect._('revert');
  static const revertLayer = WebkitUserSelect._('revert-layer');
}
