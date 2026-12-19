part of 'reactive_web.dart';

final List<_ModalEntry> _modals = [];
String _modalOverflow = "";
String _modalOverflowPriority = "";

class _ModalEntry {
  final String id;
  final web.HTMLDialogElement dialog;
  final web.HTMLElement host;
  final Duration duration;
  final bool centered;
  final Completer<dynamic> result = Completer<dynamic>();
  bool closing = false;
  _ModalEntry({
    required this.id,
    required this.dialog,
    required this.host,
    required this.duration,
    this.centered = false,
  });
}

/// [🇬🇧] Opens a bottom-sheet modal with a title and action [buttons], returning the chosen result.
///
/// [🇹🇷] Başlık ve işlem düğmeleriyle alttan açılan bir pencere (modal) açar ve seçilen sonucu döndürür.
///
/// [🇮🇳] शीर्षक और एक्शन [buttons] के साथ एक बॉटम मोडल खोलता है और चुना गया परिणाम लौटाता है।
///
/// Example:
/// ```dart
/// final choice = await showModal(
///   title: "Select",
///   buttons: [modalButton("OK", result: true)],
/// );
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<dynamic> showModal({
  required String title,
  required List<Block> buttons,
  Decoration? decoration,
  Decoration? titleDecoration,
  double maxHeight = 70,
  bool dismissible = true,
  bool closeOnEscape = true,
  Duration animationDuration = const Duration(milliseconds: 300),
}) async {
  final root = _getOverlayRoot();
  if (root == null) return null;
  final id = _nextOverlayId();
  final duration =
      web.window.matchMedia("(prefers-reduced-motion: reduce)").matches
      ? Duration.zero
      : animationDuration;
  final ms = duration.inMilliseconds;
  final height = maxHeight.clamp(10, 100);
  final dialog = web.document.createElement("dialog") as web.HTMLDialogElement;
  final host = web.document.createElement("div") as web.HTMLElement;
  final style = web.document.createElement("style");
  dialog.setAttribute("aria-label", title);
  dialog.setAttribute("data-tutisella-modal-shell", "");
  style.textContent = """
    dialog[data-tutisella-modal-shell]::backdrop {
      background: transparent;
      backdrop-filter: none;
    }
  """;
  dialog.setAttribute("autofocus", "");
  dialog.style.cssText =
      """
  position: fixed;
  inset: 0;
  width: 100%;
  height: 100%;
  max-width: none;
  max-height: none;
  margin: 0;
  padding: 0;
  border: none;
  border-radius: 0;
  box-shadow: none;
  background: rgba(0, 0, 0, 0);
  overflow: clip;
  display: flex;
  align-items: flex-end;
  justify-content: center;
  pointer-events: auto;
  box-sizing: border-box;
  transition: background-color ${ms}ms ease;
""";
  host.style.cssText =
      """
    width: 100%;
    min-width: 0;
    max-height: ${height}dvh;
    transform: translateY(100%);
    transition: transform ${ms}ms cubic-bezier(0.22, 1, 0.36, 1);
  """;
  final content = Block(
    tag: "div",
    decoration: Decoration(
      raw: {
        "display": "flex",
        "flex-direction": "column",
        "max-height": "${height}dvh",
        "min-height": "0",
        "width": "100%",
      },
    ),
    contents: [
      Block(
        tag: "h3",
        text: title,
        decoration: Decoration(
          raw: {
            "margin": "12px 16px",
            "text-align": "center",
            "color": "#FFFFFF",
            "white-space": "nowrap",
            "overflow": "hidden",
            "text-overflow": "ellipsis",
            "flex-shrink": "0",
          },
        ).merge(titleDecoration),
      ),
      Block(
        tag: "div",
        className: "tutisella-modal",
        decoration: Decoration(
          raw: {
            "width": "100%",
            "box-sizing": "border-box",
            "min-height": "0",
            "overflow-y": "auto",
            "overscroll-behavior": "contain",
            "border-radius": "20px 20px 0 0",
            "padding": "8px 8px max(8px, env(safe-area-inset-bottom))",
            "display": "flex",
            "flex-direction": "column",
            "gap": "4px",
          },
        ).merge(decoration),
        contents: buttons,
      ),
    ],
  );
  final entry = _ModalEntry(
    id: id,
    dialog: dialog,
    host: host,
    duration: duration,
  );
  if (_modals.isEmpty) {
    _lockModalScroll();
  }
  _modals.add(entry);
  dialog.appendChild(style);
  dialog.appendChild(host);
  root.appendChild(dialog);
  try {
    _mountOverlay(id, host, content);
    dialog.addEventListener(
      "click",
      ((web.Event event) {
        if (dismissible && event.target == dialog) {
          _closeModal(entry);
        }
      }).toJS,
    );
    dialog.addEventListener(
      "cancel",
      ((web.Event event) {
        event.preventDefault();
        if (closeOnEscape) {
          _closeModal(entry);
        }
      }).toJS,
    );
    dialog.addEventListener(
      "close",
      ((web.Event event) {
        _finishModal(entry, null);
      }).toJS,
    );
    dialog.showModal();
    host.getBoundingClientRect();
    dialog.style.setProperty("background-color", "rgba(0, 0, 0, 0.6)");
    host.style.setProperty("transform", "translateY(0)");
  } catch (e) {
    log.error("Modal açılamadı: $e", sender: "MODAL");
    _finishModal(entry, null);
  }
  return entry.result.future;
}

/// [🇬🇧] Closes the active modal and resolves its future with [result].
///
/// [🇹🇷] Etkin modal pencereyi kapatır ve sonucunu [result] ile tamamlar.
///
/// [🇮🇳] सक्रिय मोडल को बंद करता है और उसका परिणाम [result] के साथ पूरा करता है।
///
/// Example:
/// ```dart
/// await closeModal(true);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<void> closeModal([dynamic result]) async {
  if (!_isCurrentNavigationScope) return;
  if (_modals.isEmpty || _modals.last.centered) return;
  await _closeModal(_modals.last, result);
}

Future<void> _closeModal(_ModalEntry entry, [dynamic result]) async {
  if (entry.closing) {
    await entry.result.future;
    return;
  }
  entry.closing = true;
  entry.host.setAttribute("inert", "");
  entry.dialog.style.setProperty("background-color", "rgba(0, 0, 0, 0)");
  if (entry.centered) {
    entry.host.style.setProperty("transform", "scale(0.92)");
    entry.host.style.setProperty("opacity", "0");
  } else {
    entry.host.style.setProperty("transform", "translateY(100%)");
  }
  await Future<void>.delayed(entry.duration);
  _finishModal(entry, result);
}

void _finishModal(_ModalEntry entry, dynamic result) {
  if (!_modals.remove(entry)) return;
  if (entry.dialog.open) {
    entry.dialog.close();
  }
  _unmountOverlay(entry.id);
  entry.dialog.remove();
  if (_modals.isEmpty) {
    _unlockModalScroll();
  }
  entry.result.complete(result);
}

void _lockModalScroll() {
  final html = web.document.documentElement as web.HTMLElement?;
  if (html == null) return;
  _modalOverflow = html.style.getPropertyValue("overflow");
  _modalOverflowPriority = html.style.getPropertyPriority("overflow");
  html.style.setProperty("overflow", "hidden", "important");
}

void _unlockModalScroll() {
  final html = web.document.documentElement as web.HTMLElement?;
  if (html == null) return;
  if (_modalOverflow.isEmpty) {
    html.style.removeProperty("overflow");
  } else {
    html.style.setProperty("overflow", _modalOverflow, _modalOverflowPriority);
  }
}
