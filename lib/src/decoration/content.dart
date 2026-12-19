part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `content` style property.
///
/// [🇹🇷] `content` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `content` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(content: Content.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Content extends PageDecorationValue {
  const Content._(super.value) : super._();
  static const normal = Content._('normal');
  static const none = Content._('none');
  static const contents = Content._('contents');
  static const openQuote = Content._('open-quote');
  static const closeQuote = Content._('close-quote');
  static const noOpenQuote = Content._('no-open-quote');
  static const noCloseQuote = Content._('no-close-quote');
  static const inherit = Content._('inherit');
  static const initial = Content._('initial');
  static const unset = Content._('unset');
  static const revert = Content._('revert');
  static const revertLayer = Content._('revert-layer');

  factory Content.url(String url) => Content._(_cssUrl(url));
}
