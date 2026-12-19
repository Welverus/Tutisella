import 'package:tutisella/tutisella.dart';

/// [🇬🇧] Typography block builders for headings, paragraphs, code, quotes, spans, and rich text.
///
/// [🇹🇷] Başlık, paragraf, kod, alıntı, span ve zengin metin tipografi blokları oluşturur.
///
/// [🇮🇳] शीर्षक, अनुच्छेद, कोड, उद्धरण, स्पैन और रिच टेक्स्ट टाइपोग्राफी ब्लॉक बनाता है।
///
/// Example:
/// ```dart
/// Text.h1("Welcome")
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Text {
  static Block _build(
    String tag,
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) {
    return Block(
      id: id ?? "",
      tag: tag,
      text: text,
      decoration: decoration,
      attributes: attributes,
    );
  }

  static Block h1(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "h1",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block h2(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "h2",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block h3(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "h3",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block h4(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "h4",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block h5(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "h5",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block h6(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "h6",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block p(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) =>
      _build("p", text, id: id, decoration: decoration, attributes: attributes);
  static Block span(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "span",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block b(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) =>
      _build("b", text, id: id, decoration: decoration, attributes: attributes);
  static Block strong(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "strong",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block i(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) =>
      _build("i", text, id: id, decoration: decoration, attributes: attributes);
  static Block em(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "em",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block u(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) =>
      _build("u", text, id: id, decoration: decoration, attributes: attributes);
  static Block s(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) =>
      _build("s", text, id: id, decoration: decoration, attributes: attributes);
  static Block small(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "small",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block mark(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "mark",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block del(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "del",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block ins(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "ins",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block sub(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "sub",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block sup(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "sup",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block code(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "code",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block pre(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "pre",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block blockquote(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "blockquote",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block q(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) =>
      _build("q", text, id: id, decoration: decoration, attributes: attributes);
  static Block cite(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "cite",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block abbr(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "abbr",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block kbd(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "kbd",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block samp(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "samp",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block variable(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "var",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block dfn(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "dfn",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block time(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "time",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block address(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "address",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block label(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => _build(
    "label",
    text,
    id: id,
    decoration: decoration,
    attributes: attributes,
  );
  static Block a(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) =>
      _build("a", text, id: id, decoration: decoration, attributes: attributes);
  static Block br() {
    return Block(tag: "br", id: "");
  }

  static Block wbr() {
    return Block(tag: "wbr", id: "");
  }

  static Block rich({
    required List<Block> contents,
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) {
    return Block(
      id: id ?? "",
      tag: "span",
      contents: contents,
      decoration: decoration,
      attributes: attributes,
    );
  }
}
