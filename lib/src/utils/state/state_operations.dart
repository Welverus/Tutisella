part of 'reactive_web.dart';

final Map<String, _StateChange> _stateChanges = {};
final Map<String, Block> _stateBases = {};

class _StateChange {
  Block? block;
  String? text;
  Decoration? decoration;
  List<Block>? contents;
  String? value;
  bool? checked;
  web.Element? valueNode;
  web.Element? checkedNode;
  bool? visible;
  bool removed = false;
  final Map<String, Object?> attributes = {};
  final Map<String, EventCallback> attributeEvents = {};
  Map<String, EventCallback>? events;
}

/// [🇬🇧] Controls and reads a rendered [Block] by its DOM [id] without re-rendering the entire page.
///
/// [🇹🇷] Tüm sayfayı yeniden çizmeden DOM [id] değeri üzerinden işlenmiş bir [Block] öğesini yönetir ve okur.
///
/// [🇮🇳] पूरे पेज को फिर से रेंडर किए बिना उसके DOM [id] द्वारा रेंडर किए गए [Block] को नियंत्रित और पढ़ता है।
///
/// Example:
/// ```dart
/// State("title").setText("Updated");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class State {
  final String id;
  State(this.id);
  web.Element? get _node {
    if (!_isCurrentNavigationScope) return null;
    return web.document.getElementById(id);
  }

  void _update(void Function(_StateChange change) callback) {
    if (_node == null || !_stateBases.containsKey(id)) return;
    final change = _stateChanges.putIfAbsent(id, _StateChange.new);
    callback(change);
    _refreshStateBlock(id);
  }

  void setText(String text) {
    _update((change) {
      change.text = text;
      change.contents = [];
    });
  }

  void setDecoration(Decoration decoration) {
    _update((change) {
      change.decoration = (change.decoration ?? Decoration()).merge(decoration);
    });
  }

  void setAttributes(Attributes attributes) {
    _update((change) {
      for (final entry in attributes.toMap().entries) {
        final key = entry.key.toLowerCase();
        if (key == "id" || key == "data-tutisella-id") continue;
        change.attributes[key] = entry.value;
      }
      change.attributeEvents.addAll(attributes.events);
    });
  }

  void setContents(List<Block> contents) {
    _update((change) {
      change.contents = List<Block>.of(contents);
    });
  }

  void setBlock(Block block) {
    if (_node == null || !_stateBases.containsKey(id)) return;
    final attributes = block.attributes ?? Attributes();
    _stateChanges[id] = _StateChange()
      ..block = block.copyWith(
        id: id,
        attributes: attributes.copyWith(raw: {...attributes.raw, "id": id}),
      );
    _refreshStateBlock(id);
  }

  void setValue(String value) {
    final node = _node;
    if (node == null || !_stateBases.containsKey(id)) return;
    final current = _readProperty(node, "value");
    if (current is! String) return;
    if (node.localName == "input" &&
        (node as web.HTMLInputElement).type == "file" &&
        value.isNotEmpty) {
      return;
    }
    if (current != value) {
      node.setProperty("value".toJS, value.toJS);
    }
    final change = _stateChanges.putIfAbsent(id, _StateChange.new);
    change.value = value;
    change.valueNode = node;
  }

  void setChecked(bool checked) {
    final node = _node;
    if (node == null || !_stateBases.containsKey(id)) return;
    final current = _readProperty(node, "checked");
    if (current is! bool) return;
    if (current != checked) {
      node.setProperty("checked".toJS, checked.toJS);
    }
    final change = _stateChanges.putIfAbsent(id, _StateChange.new);
    change.checked = checked;
    change.checkedNode = node;
  }

  void setEnabled(bool enabled) {
    _update((change) {
      change.attributes["disabled"] = !enabled;
    });
  }

  void setVisible(bool visible) {
    _update((change) {
      change.visible = visible;
    });
  }

  void setEvents(Map<String, EventCallback> events) {
    _update((change) {
      change.events = Map<String, EventCallback>.of(events);
    });
  }

  List<Block> _contents(_StateChange change) {
    return List<Block>.of(
      change.contents ??
          change.block?.contents ??
          _stateBases[id]?.contents ??
          [],
    );
  }

  void addContent(Block content) {
    _update((change) {
      change.contents = _contents(change)..add(content);
    });
  }

  void removeContent(String id) {
    _update((change) {
      change.contents = _contents(change)
        ..removeWhere((block) => block.id == id);
    });
  }

  void clearContents() {
    setContents([]);
  }

  String? getText() {
    return _node?.textContent;
  }

  String? getValue() {
    return _readProperty(_node, "value") as String?;
  }

  bool? getChecked() {
    return _readProperty(_node, "checked") as bool?;
  }

  Map<String, String> getDecoration() {
    final values = <String, String>{};
    final node = _node;
    if (node == null) return values;
    final object = node.getProperty<JSObject?>("style".toJS);
    if (object == null) return values;
    final style = object as web.CSSStyleDeclaration;
    for (int i = 0; i < style.length; i++) {
      final name = style.item(i);
      final value = style.getPropertyValue(name);
      final priority = style.getPropertyPriority(name);
      values[name] = priority.isEmpty ? value : "$value !$priority";
    }
    return values;
  }

  Map<String, String> getAttributes() {
    final values = <String, String>{};
    final node = _node;
    if (node == null) return values;
    for (int i = 0; i < node.attributes.length; i++) {
      final attribute = node.attributes.item(i);
      if (attribute != null) {
        values[attribute.name] = attribute.value;
      }
    }
    return values;
  }

  double? getWidth() {
    return _node?.getBoundingClientRect().width.toDouble();
  }

  double? getHeight() {
    return _node?.getBoundingClientRect().height.toDouble();
  }

  bool exists() {
    return _node != null;
  }

  void focus() {
    final node = _node;
    if (node == null) return;
    final method = node.getProperty<JSAny?>("focus".toJS);
    if (method != null && method.isA<JSFunction>()) {
      node.callMethod<JSAny?>("focus".toJS);
    }
  }

  void blur() {
    final node = _node;
    if (node == null) return;
    final method = node.getProperty<JSAny?>("blur".toJS);
    if (method != null && method.isA<JSFunction>()) {
      node.callMethod<JSAny?>("blur".toJS);
    }
  }

  void scrollTo() {
    _node?.scrollIntoView();
  }

  void remove() {
    _update((change) {
      change.removed = true;
    });
  }

  void reset() {
    if (!_isCurrentNavigationScope) return;
    final change = _stateChanges.remove(id);
    if (change == null) return;
    setState();
    final node = _node;
    final base = _stateBases[id];
    if (node == null || base == null) return;
    final path = node.getAttribute("data-tutisella-id");
    if (path == null) return;
    final resolved = _resolveStateBlock(base, {});
    if (resolved == null) return;
    final template = _stateTemplate(resolved.toHTML(path: path));
    final original = template.content.getElementById(id);
    if (original == null) return;
    if (change.value != null) {
      final value = _readProperty(original, "value");
      if (value is String) {
        node.setProperty("value".toJS, value.toJS);
      }
    }
    if (change.checked != null) {
      final checked = _readProperty(original, "checked");
      if (checked is bool) {
        node.setProperty("checked".toJS, checked.toJS);
      }
    }
  }
}

web.HTMLTemplateElement _stateTemplate(String html) {
  final template =
      web.document.createElement("template") as web.HTMLTemplateElement;
  template.innerHTML = html.toJS;
  return template;
}

Block? _resolveStateBlock(Block source, Map<String, Block> bases) {
  final id = source.id;
  if (id.isNotEmpty) bases[id] = source;
  final change = _stateChanges[id];
  if (change?.removed == true) return null;
  var block = change?.block ?? source;
  var attributes = block.attributes;
  var decoration = block.decoration;
  if (change != null) {
    if (change.attributes.isNotEmpty || change.visible != null) {
      attributes = (attributes ?? Attributes()).copyWith(
        raw: {
          ...?attributes?.raw,
          ...change.attributes,
          if (change.visible != null) "hidden": !change.visible!,
        },
      );
    }
    if (change.decoration != null || change.visible == false) {
      decoration =
          decoration ??
          (attributes?.raw.containsKey("style") == true
              ? null
              : attributes?.style?.decoration) ??
          Decoration();
      decoration = decoration.merge(change.decoration);
      if (change.visible == false) {
        decoration = decoration.copyWith(
          raw: {...decoration.raw, "display": "none !important"},
        );
      }
    }
  }
  final children = <Block>[];
  for (final child in change?.contents ?? block.contents ?? <Block>[]) {
    final resolved = _resolveStateBlock(child, bases);
    if (resolved != null) children.add(resolved);
  }
  return block.copyWith(
    text: change?.text,
    contents: children,
    decoration: decoration,
    attributes: attributes,
  );
}

List<Block> _prepareState(Page? page) {
  final bases = <String, Block>{};
  final contents = <Block>[];
  for (final block in page?.buildContents(_pageData) ?? <Block>[]) {
    final resolved = _resolveStateBlock(block, bases);
    if (resolved != null) contents.add(resolved);
  }
  for (final entry in _overlays.values) {
    _renderOverlay(entry, bases);
  }
  _stateBases
    ..clear()
    ..addAll(bases);
  _stateChanges.removeWhere((id, change) => !bases.containsKey(id));
  return contents;
}

Map<String, EventCallback> _stateCallbacks(Block block) {
  final change = _stateChanges[block.id];
  return change?.events ?? {...block.events, ...?change?.attributeEvents};
}

void _applyLiveState(Block block, web.Element node) {
  final change = _stateChanges[block.id];
  if (change == null) return;
  final value = change.value;
  final checked = change.checked;
  if (value != null && change.valueNode != node) {
    final current = _readProperty(node, "value");
    final isFile =
        node.localName == "input" &&
        (node as web.HTMLInputElement).type == "file";
    if (current is String && current != value && (!isFile || value.isEmpty)) {
      node.setProperty("value".toJS, value.toJS);
    }
    change.valueNode = node;
  }
  if (checked != null && change.checkedNode != node) {
    final current = _readProperty(node, "checked");
    if (current is bool && current != checked) {
      node.setProperty("checked".toJS, checked.toJS);
    }
    change.checkedNode = node;
  }
}

void _refreshStateBlock(String id) {
  final node = web.document.getElementById(id);
  final base = _stateBases[id];
  if (node == null || base == null) return;
  final path = node.getAttribute("data-tutisella-id");
  final parent = node.parentNode;
  if (path == null || parent == null) return;
  final oldIds = <String>{};
  final descendants = node.querySelectorAll("[data-tutisella-id]");
  for (int i = 0; i < descendants.length; i++) {
    final child = descendants.item(i) as web.Element?;
    if (child != null) oldIds.add(child.id);
  }
  final bases = <String, Block>{};
  final block = _resolveStateBlock(base, bases);
  _stateBases.addAll(bases);
  for (final oldId in oldIds) {
    if (!bases.containsKey(oldId)) {
      _stateBases.remove(oldId);
      _stateChanges.remove(oldId);
    }
  }
  final template = _stateTemplate(block?.toHTML(path: path) ?? "");
  final next = template.content.getElementById(id);
  final selector = '[data-tutisella-style="$path"]';
  final oldStyle = web.document.querySelector(selector);
  final newStyle = template.content.querySelector(selector);
  if (newStyle == null) {
    oldStyle?.remove();
  } else if (oldStyle == null) {
    parent.insertBefore(newStyle.cloneNode(true), node);
  } else {
    _patchNode(oldStyle, newStyle);
  }
  final active = <(String, String)>{};
  if (next == null) {
    node.remove();
  } else {
    if (_matches(node, next)) {
      _patchNode(node, next);
    } else {
      parent.replaceChild(next.cloneNode(true), node);
    }
    if (block != null) {
      _registerElement(block, path, active);
    }
  }
  _bindings.removeWhere((key, binding) {
    final bindingPath = key.$1;
    final inside = bindingPath == path || bindingPath.startsWith("$path-");
    if (!inside || active.contains(key)) return false;
    binding.dispose();
    return true;
  });
}
