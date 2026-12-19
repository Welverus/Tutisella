part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `content-visibility` style property.
///
/// [🇹🇷] `content-visibility` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `content-visibility` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(contentVisibility: ContentVisibility.visible)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ContentVisibility extends PageDecorationValue {
  const ContentVisibility._(super.value) : super._();
  static const visible = ContentVisibility._('visible');
  static const auto = ContentVisibility._('auto');
  static const hidden = ContentVisibility._('hidden');
  static const inherit = ContentVisibility._('inherit');
  static const initial = ContentVisibility._('initial');
  static const unset = ContentVisibility._('unset');
  static const revert = ContentVisibility._('revert');
  static const revertLayer = ContentVisibility._('revert-layer');
}
