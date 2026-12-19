part of 'reactive_web.dart';

/// [🇬🇧] Opens a centered dialog overlay displaying the given [content] block.
///
/// [🇹🇷] Verilen [content] bloğunu ekranın ortasında bir pencere (dialog) olarak gösterir.
///
/// [🇮🇳] दिए गए [content] ब्लॉक को स्क्रीन के बीच में एक डायलॉग ओवरले के रूप में खोलता है।
///
/// Example:
/// ```dart
/// await showDialog(content: .p("Hello dialog"));
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<dynamic> showDialog({
  required Block content,
  bool dismissible = true,
  bool closeOnEscape = true,
  Duration animationDuration = const Duration(milliseconds: 200),
  String label = "Dialog",
}) async {
  final root = _getOverlayRoot();
  if (root == null) return null;
  final id = _nextOverlayId();
  final duration =
      web.window.matchMedia("(prefers-reduced-motion: reduce)").matches
      ? Duration.zero
      : animationDuration;
  final ms = duration.inMilliseconds;
  final dialog = web.document.createElement("dialog") as web.HTMLDialogElement;
  final host = web.document.createElement("div") as web.HTMLElement;
  final style = web.document.createElement("style");
  dialog.setAttribute("autofocus", "");
  dialog.setAttribute("aria-label", label);
  dialog.setAttribute("data-tutisella-dialog-shell", "");
  style.textContent = """
    dialog[data-tutisella-dialog-shell]::backdrop {
      background: transparent;
      backdrop-filter: none;
    }
  """;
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
    align-items: center;
    justify-content: center;
    pointer-events: auto;
    box-sizing: border-box;
    transition: background-color ${ms}ms ease;
  """;
  host.style.cssText =
      """
    min-width: 0;
    max-width: calc(100% - 32px);
    max-height: calc(100dvh - 32px);
    overflow: auto;
    overscroll-behavior: contain;
    box-sizing: border-box;
    transform: scale(0.92);
    opacity: 0;
    transition: transform ${ms}ms ease, opacity ${ms}ms ease;
  """;
  final entry = _ModalEntry(
    id: id,
    dialog: dialog,
    host: host,
    duration: duration,
    centered: true,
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
    host.style.setProperty("transform", "scale(1)");
    host.style.setProperty("opacity", "1");
  } catch (e) {
    log.error("Dialog açılamadı: $e", sender: "DIALOG");
    _finishModal(entry, null);
  }
  return entry.result.future;
}

/// [🇬🇧] Closes the active dialog and resolves its future with [result].
///
/// [🇹🇷] Etkin dialog penceresini kapatır ve sonucunu [result] ile tamamlar.
///
/// [🇮🇳] सक्रिय डायलॉग को बंद करता है और उसका परिणाम [result] के साथ पूरा करता है।
///
/// Example:
/// ```dart
/// await closeDialog("done");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<void> closeDialog([dynamic result]) async {
  if (!_isCurrentNavigationScope) return;
  if (_modals.isEmpty || !_modals.last.centered) return;
  await _closeModal(_modals.last, result);
}
