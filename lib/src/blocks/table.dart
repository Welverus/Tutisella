import 'package:tutisella/tutisella.dart';

import 'block_builder.dart';

/// [🇬🇧] Table block builders for `<table>`, `<thead>`, `<tbody>`, `<tfoot>`, rows, and cells.
///
/// [🇹🇷] `<table>`, `<thead>`, `<tbody>`, `<tfoot>`, satır ve hücre tablo blokları oluşturur.
///
/// [🇮🇳] `<table>`, `<thead>`, `<tbody>`, `<tfoot>`, पंक्ति और सेल टेबल ब्लॉक बनाता है।
///
/// Example:
/// ```dart
/// Table.create(rows: [Table.row(contents: [Table.cell(text: "Cell")])])
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Table {
  static Block create({
    required List<Block> rows,
    List<Block>? headers,
    List<Block>? footer,
    String? caption,
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "table",
    id: id,
    decoration: decoration,
    attributes: attributes,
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
    Attributes? attributes,
  }) => buildBlock(
    "thead",
    id: id,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
  );
  static Block body({
    required List<Block> contents,
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "tbody",
    id: id,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
  );
  static Block foot({
    required List<Block> contents,
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "tfoot",
    id: id,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
  );
  static Block row({
    required List<Block> contents,
    String? id,
    Decoration? decoration,
    Attributes? attributes,
    EventCallback? onClick,
  }) => buildBlock(
    "tr",
    id: id,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
    onClick: onClick,
  );
  static Block cell({
    String? text,
    List<Block>? contents,
    String? id,
    int? colSpan,
    int? rowSpan,
    Decoration? decoration,
    Attributes? attributes,
    EventCallback? onClick,
  }) => buildBlock(
    "td",
    id: id,
    text: text,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
    onClick: onClick,
    raw: {"colspan": colSpan, "rowspan": rowSpan},
  );
  static Block header({
    String? text,
    List<Block>? contents,
    String? id,
    String? scope,
    int? colSpan,
    int? rowSpan,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "th",
    id: id,
    text: text,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
    raw: {"scope": scope, "colspan": colSpan, "rowspan": rowSpan},
  );
}
