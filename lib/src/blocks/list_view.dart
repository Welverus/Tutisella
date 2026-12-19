import 'package:tutisella/tutisella.dart';

import 'block_builder.dart';

/// [🇬🇧] List block builders for ordered (`<ol>`), unordered (`<ul>`), item (`<li>`), and definition lists.
///
/// [🇹🇷] Sıralı (`<ol>`), sırasız (`<ul>`), liste öğesi (`<li>`) ve tanım listesi blokları oluşturur.
///
/// [🇮🇳] क्रमबद्ध (`<ol>`), अक्रमित (`<ul>`), आइटम (`<li>`) और विवरण सूची ब्लॉक बनाता है।
///
/// Example:
/// ```dart
/// ListView.unordered(contents: [ListView.item(text: "First")])
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class ListView {
  static Block ordered({
    required List<Block> contents,
    String? id,
    int? start,
    String? type,
    bool? reversed,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "ol",
    id: id,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
    raw: {"start": start, "type": type, "reversed": reversed},
  );
  static Block unordered({
    required List<Block> contents,
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "ul",
    id: id,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
  );
  static Block item({
    String? text,
    List<Block>? contents,
    String? id,
    int? value,
    Decoration? decoration,
    Attributes? attributes,
    EventCallback? onClick,
  }) => buildBlock(
    "li",
    id: id,
    text: text,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
    onClick: onClick,
    raw: {"value": value},
  );
  static Block description({
    required List<Block> contents,
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "dl",
    id: id,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
  );
  static Block term(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "dt",
    id: id,
    text: text,
    decoration: decoration,
    attributes: attributes,
  );
  static Block definition(
    String text, {
    String? id,
    List<Block>? contents,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "dd",
    id: id,
    text: text,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
  );
}
