import 'package:tutisella/tutisella.dart';

import 'block_builder.dart';

class ListView {
  static Block ordered({
    required List<Block> contents,
    String? id,
    int? start,
    String? type,
    bool? reversed,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => buildBlock(
    "ol",
    id: id,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
    attributes: {"start": start, "type": type, "reversed": reversed},
  );
  static Block unordered({
    required List<Block> contents,
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => buildBlock(
    "ul",
    id: id,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block item({
    String? text,
    List<Block>? contents,
    String? id,
    int? value,
    Decoration? decoration,
    Attirbutes? attirbutes,
    EventCallback? onClick,
  }) => buildBlock(
    "li",
    id: id,
    text: text,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
    onClick: onClick,
    attributes: {"value": value},
  );
  static Block description({
    required List<Block> contents,
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => buildBlock(
    "dl",
    id: id,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block term(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => buildBlock(
    "dt",
    id: id,
    text: text,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block definition(
    String text, {
    String? id,
    List<Block>? contents,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => buildBlock(
    "dd",
    id: id,
    text: text,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
  );
}
