import 'package:tutisella/tutisella.dart';

import 'block_builder.dart';

class Form {
  static Block create({
    required List<Block> contents,
    String? id,
    String? name,
    String? action,
    String method = "post",
    String? enctype,
    String? target,
    String? autocomplete,
    bool? noValidate,
    Decoration? decoration,
    Attirbutes? attirbutes,
    EventCallback? onSubmit,
    EventCallback? onReset,
  }) => buildBlock(
    "form",
    id: id,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
    onSubmit: onSubmit,
    onReset: onReset,
    attributes: {
      "name": name,
      "action": action,
      "method": method,
      "enctype": enctype,
      "target": target,
      "autocomplete": autocomplete,
      "novalidate": noValidate,
    },
  );
  static Block fieldset({
    required List<Block> contents,
    String? id,
    String? name,
    bool? disabled,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => buildBlock(
    "fieldset",
    id: id,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
    attributes: {"name": name, "disabled": disabled},
  );
  static Block legend(
    String text, {
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => buildBlock(
    "legend",
    id: id,
    text: text,
    decoration: decoration,
    attirbutes: attirbutes,
  );
  static Block label(
    String text, {
    String? id,
    String? forId,
    List<Block>? contents,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => buildBlock(
    "label",
    id: id,
    text: text,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
    attributes: {"for": forId},
  );
  static Block output({
    String? id,
    String? name,
    String? value,
    String? forId,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => buildBlock(
    "output",
    id: id,
    text: value,
    decoration: decoration,
    attirbutes: attirbutes,
    attributes: {"name": name, "for": forId},
  );
}
