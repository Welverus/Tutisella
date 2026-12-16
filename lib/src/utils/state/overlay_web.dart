part of 'reactive_web.dart';

web.HTMLElement? _overlayRoot;
int _overlayCounter = 0;
final Map<String, _OverlayEntry> _overlays = {};

class _OverlayEntry {
  final String id;
  final web.HTMLElement host;
  final Block content;
  Block? resolved;
  final Set<String> ids = {};
  _OverlayEntry(this.id, this.host, this.content);
}

web.HTMLElement? _getOverlayRoot() {
  if (!_isCurrentNavigationScope) return null;
  final body = web.document.body;
  if (body == null) return null;
  if (_overlayRoot != null) return _overlayRoot;
  final root = web.document.createElement("div") as web.HTMLElement;
  root.id = "tutisella-overlay-root";
  root.style.cssText = """
    position: fixed;
    inset: 0;
    z-index: 2147483647;
    pointer-events: none;
  """;
  body.appendChild(root);
  return _overlayRoot = root;
}

String _nextOverlayId() {
  return "overlay-${++_overlayCounter}";
}

void _mountOverlay(String id, web.HTMLElement host, Block content) {
  final entry = _OverlayEntry(id, host, content);
  _overlays[id] = entry;
  _renderOverlay(entry, _stateBases);
  final block = entry.resolved;
  if (block != null) {
    _registerElement(block, id, {});
  }
}

void _renderOverlay(_OverlayEntry entry, Map<String, Block> bases) {
  final overlayBases = <String, Block>{};
  entry.resolved = _resolveStateBlock(entry.content, overlayBases);
  entry.ids.addAll(overlayBases.keys);
  bases.addAll(overlayBases);
  final template = _stateTemplate(entry.resolved?.toHTML(path: entry.id) ?? "");
  _patchChildren(entry.host, template.content);
}

void _unmountOverlay(String id) {
  final entry = _overlays.remove(id);
  if (entry == null) return;
  final nodes = entry.host.querySelectorAll("[data-tutisella-id]");
  for (int i = 0; i < nodes.length; i++) {
    final node = nodes.item(i) as web.Element?;
    if (node != null) entry.ids.add(node.id);
  }
  for (final id in entry.ids) {
    _stateBases.remove(id);
    _stateChanges.remove(id);
  }
  _bindings.removeWhere((key, binding) {
    if (key.$1 != id && !key.$1.startsWith("$id-")) {
      return false;
    }
    binding.dispose();
    return true;
  });
  entry.host.remove();
}
