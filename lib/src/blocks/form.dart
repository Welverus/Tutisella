import 'package:tutisella/tutisella.dart';

import 'block_builder.dart';

/// [🇬🇧] Factory builders for `<form>`, `<fieldset>`, `<legend>`, `<label>`, and `<output>` blocks.
///
/// [🇹🇷] `<form>`, `<fieldset>`, `<legend>`, `<label>` ve `<output>` blokları için oluşturucular sunar.
///
/// [🇮🇳] `<form>`, `<fieldset>`, `<legend>`, `<label>` और `<output>` ब्लॉक के लिए बिल्डर प्रदान करता है।
///
/// Example:
/// ```dart
/// Form.create(contents: [Input.text(name: "email"), Button.submit("Send")])
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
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
    Attributes? attributes,
    EventCallback? onSubmit,
    EventCallback? onReset,
  }) => buildBlock(
    "form",
    id: id,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
    onSubmit: onSubmit,
    onReset: onReset,
    raw: {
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
    Attributes? attributes,
  }) => buildBlock(
    "fieldset",
    id: id,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
    raw: {"name": name, "disabled": disabled},
  );
  static Block legend(
    String text, {
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "legend",
    id: id,
    text: text,
    decoration: decoration,
    attributes: attributes,
  );
  static Block label(
    String text, {
    String? id,
    String? forId,
    List<Block>? contents,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "label",
    id: id,
    text: text,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
    raw: {"for": forId},
  );
  static Block output({
    String? id,
    String? name,
    String? value,
    String? forId,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "output",
    id: id,
    text: value,
    decoration: decoration,
    attributes: attributes,
    raw: {"name": name, "for": forId},
  );
}
