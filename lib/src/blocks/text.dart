import 'package:tutisella/tutisella.dart';

class Text {
  static Block _build(
    String tag,
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) {
    return Block(
      id: id ?? "",
      tag: tag,
      text: text,
      decoration: decoration,
      attirbutes: attirbutes,
    );
  }

  static Block h1(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "h1",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block h2(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "h2",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block h3(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "h3",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block h4(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "h4",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block h5(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "h5",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block h6(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "h6",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block p(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) =>
      _build("p", text, id: id, decoration: decoration, attirbutes: attirbutes);
  static Block span(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "span",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block b(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) =>
      _build("b", text, id: id, decoration: decoration, attirbutes: attirbutes);
  static Block strong(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "strong",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block i(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) =>
      _build("i", text, id: id, decoration: decoration, attirbutes: attirbutes);
  static Block em(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "em",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block u(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) =>
      _build("u", text, id: id, decoration: decoration, attirbutes: attirbutes);
  static Block s(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) =>
      _build("s", text, id: id, decoration: decoration, attirbutes: attirbutes);
  static Block small(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "small",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block mark(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "mark",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block del(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "del",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block ins(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "ins",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block sub(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "sub",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block sup(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "sup",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block code(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "code",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block pre(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "pre",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block blockquote(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "blockquote",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block q(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) =>
      _build("q", text, id: id, decoration: decoration, attirbutes: attirbutes);
  static Block cite(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "cite",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block abbr(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "abbr",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block kbd(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "kbd",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block samp(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "samp",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block variable(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "var",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block dfn(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "dfn",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block time(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "time",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block address(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "address",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block label(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => _build(
    "label",
    text,
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block a(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) =>
      _build("a", text, id: id, decoration: decoration, attirbutes: attirbutes);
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
    Attirbutes? attirbutes,
  }) {
    return Block(
      id: id ?? "",
      tag: "span",
      contents: contents,
      decoration: decoration,
      attirbutes: attirbutes,
    );
  }
}
