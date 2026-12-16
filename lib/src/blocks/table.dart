import 'package:tutisella/tutisella.dart';

import 'block_builder.dart';

class Table {
  static Block create({
    required List<Block> rows,
    List<Block>? headers,
    List<Block>? footer,
    String? caption,
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => buildBlock(
    "table",
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
    contents: [
      if (caption != null) buildBlock("caption", text: caption),
      if (headers != null) head(contents: headers),
      body(contents: rows),
      if (footer != null) foot(contents: footer),
    ],
  );
  static Block head({
    required List<Block> contents,
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => buildBlock(
    "thead",
    id: id,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block body({
    required List<Block> contents,
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => buildBlock(
    "tbody",
    id: id,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block foot({
    required List<Block> contents,
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => buildBlock(
    "tfoot",
    id: id,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block row({
    required List<Block> contents,
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
    EventCallback? onClick,
  }) => buildBlock(
    "tr",
    id: id,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
    onClick: onClick,
  );
  static Block cell({
    String? text,
    List<Block>? contents,
    String? id,
    int? colSpan,
    int? rowSpan,
    Decoration? decoration,
    Attirbutes? attirbutes,
    EventCallback? onClick,
  }) => buildBlock(
    "td",
    id: id,
    text: text,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
    onClick: onClick,
    attributes: {"colspan": colSpan, "rowspan": rowSpan},
  );
  static Block header({
    String? text,
    List<Block>? contents,
    String? id,
    String? scope,
    int? colSpan,
    int? rowSpan,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => buildBlock(
    "th",
    id: id,
    text: text,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
    attributes: {"scope": scope, "colspan": colSpan, "rowspan": rowSpan},
  );
}
