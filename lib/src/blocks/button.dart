import 'package:tutisella/tutisella.dart';

import 'block_builder.dart';

class Button {
  static Block create({
    String type = "button",
    String? text,
    String? id,
    String? name,
    String? value,
    String? label,
    bool? disabled,
    List<Block>? contents,
    Decoration? decoration,
    Attributes? attributes,
    EventCallback? onClick,
  }) => buildBlock(
    "button",
    id: id,
    text: text,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
    onClick: onClick,
    raw: {
      "type": type,
      "name": name,
      "value": value,
      "disabled": disabled,
      "aria-label": label,
    },
  );
  static Block normal(
    String text, {
    String? id,
    bool? disabled,
    Decoration? decoration,
    Attributes? attributes,
    EventCallback? onClick,
  }) => create(
    text: text,
    id: id,
    disabled: disabled,
    decoration: decoration,
    attributes: attributes,
    onClick: onClick,
  );
  static Block submit(
    String text, {
    String? id,
    String? name,
    String? value,
    bool? disabled,
    Decoration? decoration,
    Attributes? attributes,
    EventCallback? onClick,
  }) => create(
    type: "submit",
    text: text,
    id: id,
    name: name,
    value: value,
    disabled: disabled,
    decoration: decoration,
    attributes: attributes,
    onClick: onClick,
  );
  static Block reset(
    String text, {
    String? id,
    bool? disabled,
    Decoration? decoration,
    Attributes? attributes,
    EventCallback? onClick,
  }) => create(
    type: "reset",
    text: text,
    id: id,
    disabled: disabled,
    decoration: decoration,
    attributes: attributes,
    onClick: onClick,
  );
}
