part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `appearance` style property.
///
/// [🇹🇷] `appearance` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `appearance` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(appearance: Appearance.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Appearance extends PageDecorationValue {
  const Appearance._(super.value) : super._();
  static const none = Appearance._('none');
  static const auto = Appearance._('auto');
  static const searchfield = Appearance._('searchfield');
  static const textarea = Appearance._('textarea');
  static const checkbox = Appearance._('checkbox');
  static const radio = Appearance._('radio');
  static const menulist = Appearance._('menulist');
  static const listbox = Appearance._('listbox');
  static const meter = Appearance._('meter');
  static const progressBar = Appearance._('progress-bar');
  static const button = Appearance._('button');
  static const textfield = Appearance._('textfield');
  static const menulistButton = Appearance._('menulist-button');
  static const inherit = Appearance._('inherit');
  static const initial = Appearance._('initial');
  static const unset = Appearance._('unset');
  static const revert = Appearance._('revert');
  static const revertLayer = Appearance._('revert-layer');
}
