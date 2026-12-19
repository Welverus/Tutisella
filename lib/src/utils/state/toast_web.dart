part of 'reactive_web.dart';

final Map<String, _ToastEntry> _toasts = {};

class _ToastEntry {
  final String id;
  final ToastPosition position;
  final web.HTMLElement shell;
  final web.HTMLElement host;
  final Duration animationDuration;
  final bool autoDismiss;
  final void Function()? onClose;
  final Set<String> pauses = {};
  final Stopwatch watch = Stopwatch();
  Duration remaining;
  Timer? timer;
  bool closing = false;
  bool foreground = true;
  bool suppressClick = false;
  int? pointer;
  double startX = 0;
  double distance = 0;
  _ToastEntry({
    required this.id,
    required this.position,
    required this.shell,
    required this.host,
    required this.animationDuration,
    required this.autoDismiss,
    required this.remaining,
    this.onClose,
  });
  void startTimer() {
    if (!autoDismiss || closing || pauses.isNotEmpty || timer != null) {
      return;
    }
    watch
      ..reset()
      ..start();
    timer = Timer(remaining, () {
      timer = null;
      watch.stop();
      removeToast(id);
    });
  }

  void pause(String reason) {
    if (!pauses.add(reason)) return;
    if (timer == null) return;
    timer?.cancel();
    timer = null;
    watch.stop();
    remaining -= watch.elapsed;
    if (remaining.isNegative) remaining = Duration.zero;
  }

  void resume(String reason) {
    pauses.remove(reason);
    startTimer();
  }

  void resetDrag() {
    final activePointer = pointer;
    pointer = null;
    if (activePointer != null && shell.hasPointerCapture(activePointer)) {
      shell.releasePointerCapture(activePointer);
    }
    distance = 0;
    host.style.setProperty(
      "transition",
      "transform ${animationDuration.inMilliseconds}ms ease",
    );
    host.style.setProperty("transform", "translateX(0)");
    resume("drag");
  }
}

bool _toastIsTop(ToastPosition position) {
  return const {
    ToastPosition.topLeft,
    ToastPosition.topCenter,
    ToastPosition.topRight,
  }.contains(position);
}

/// [🇬🇧] Displays a customizable floating toast notification on the client.
///
/// [🇹🇷] İstemci tarafında özelleştirilebilir bir bildirim (toast) gösterir.
///
/// [🇮🇳] क्लाइंट पर कस्टमाइज़ करने योग्य फ़्लोटिंग टोस्ट सूचना दिखाता है।
///
/// Example:
/// ```dart
/// showToast(content: .p("Hello"));
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
String? showToast({
  required Block content,
  ToastPosition position = ToastPosition.bottomCenter,
  Duration duration = const Duration(seconds: 5),
  Duration animationDuration = const Duration(milliseconds: 400),
  bool autoDismiss = true,
  bool swipeToDismiss = true,
  bool pauseOnHover = true,
  bool showCloseButton = true,
  Decoration? decoration,
  void Function()? onClose,
  void Function()? onTap,
}) {
  final root = _getOverlayRoot();
  if (root == null) return null;
  final id = _nextOverlayId();
  final top = _toastIsTop(position);
  final center =
      position == ToastPosition.topCenter ||
      position == ToastPosition.bottomCenter;
  final left =
      position == ToastPosition.topLeft || position == ToastPosition.bottomLeft;
  final animation =
      web.window.matchMedia("(prefers-reduced-motion: reduce)").matches
      ? Duration.zero
      : animationDuration;
  final ms = animation.inMilliseconds;
  final shell = web.document.createElement("div") as web.HTMLElement;
  final host = web.document.createElement("div") as web.HTMLElement;
  shell.style.cssText =
      """
    position: absolute;
    ${top ? "top" : "bottom"}: 20px;
    width: min(380px, calc(100vw - 32px));
    ${center
          ? "left: 0; right: 0; margin: 0 auto;"
          : left
          ? "left: 16px;"
          : "right: 16px;"}
    transform-origin: ${top ? "top" : "bottom"} center;
    transform: translateY(${top ? -40 : 40}px) scale(0.96);
    opacity: 0;
    pointer-events: auto;
    touch-action: pan-y;
    transition: transform ${ms}ms cubic-bezier(0.22, 1, 0.36, 1), opacity ${ms}ms ease;
  """;
  host.style.setProperty("transition", "transform ${ms}ms ease");
  final toast = _ToastEntry(
    id: id,
    position: position,
    shell: shell,
    host: host,
    animationDuration: animation,
    autoDismiss: autoDismiss,
    remaining: duration.isNegative ? Duration.zero : duration,
    onClose: onClose,
  );
  final block = Block(
    tag: "div",
    className: "tutisella-toast",
    decoration: Decoration(
      raw: {
        "display": "flex",
        "align-items": "center",
        "gap": "12px",
        "box-sizing": "border-box",
        "width": "100%",
        "max-height": "calc(100dvh - 40px)",
        "overflow": "auto",
        "overflow-wrap": "anywhere",
        if (onTap != null) "cursor": "pointer",
      },
    ).merge(decoration),
    onClick: onTap == null ? null : (_) => onTap(),
    contents: [
      Block(
        tag: "div",
        role: "status",
        decoration: Decoration(raw: {"flex": "1", "min-width": "0"}),
        contents: [content],
      ),
      if (showCloseButton)
        Block(
          tag: "button",
          text: "×",
          attributes: Attributes(
            raw: {"type": "button", "aria-label": "Close notification"},
          ),
          decoration: Decoration(
            raw: {
              "background": "transparent",
              "color": "inherit",
              "border": "none",
              "box-shadow": "none",
              "font-size": "22px",
              "cursor": "pointer",
              "padding": "0 4px",
              "flex-shrink": "0",
            },
          ),
          onClick: (details) {
            details.stopPropagation();
            removeToast(id);
          },
        ),
    ],
  );
  shell.appendChild(host);
  root.appendChild(shell);
  _toasts[id] = toast;
  _mountOverlay(id, host, block);
  _registerToastEvents(
    toast,
    swipeToDismiss: swipeToDismiss,
    pauseOnHover: pauseOnHover,
  );
  shell.getBoundingClientRect();
  _layoutToasts(position);
  toast.startTimer();
  return id;
}

void _layoutToasts(ToastPosition position) {
  final list = _toasts.values
      .where((toast) => toast.position == position && !toast.closing)
      .toList();
  final top = _toastIsTop(position);
  for (int i = 0; i < list.length; i++) {
    final toast = list[i];
    final depth = list.length - i - 1;
    final layer = depth.clamp(0, 3).toInt();
    final scale = 1 - layer * 0.05;
    final offset = layer * 15 * (top ? 1 : -1);
    toast.foreground = depth == 0;
    toast.shell.style.setProperty(
      "transform",
      "translateY(${offset}px) scale($scale)",
    );
    toast.shell.style.setProperty("opacity", depth > 3 ? "0" : "1");
    toast.shell.style.setProperty("z-index", "${i + 1}");
    toast.shell.style.setProperty(
      "pointer-events",
      depth == 0 ? "auto" : "none",
    );
    if (depth == 0) {
      toast.shell.removeAttribute("inert");
      toast.shell.removeAttribute("aria-hidden");
    } else {
      toast.shell.setAttribute("inert", "");
      toast.shell.setAttribute("aria-hidden", "true");
      toast.resetDrag();
      toast.resume("hover");
      toast.resume("focus");
    }
  }
}

void _registerToastEvents(
  _ToastEntry toast, {
  required bool swipeToDismiss,
  required bool pauseOnHover,
}) {
  final shell = toast.shell;
  if (pauseOnHover) {
    shell.addEventListener(
      "pointerenter",
      ((web.Event event) {
        toast.pause("hover");
      }).toJS,
    );
    shell.addEventListener(
      "pointerleave",
      ((web.Event event) {
        toast.resume("hover");
      }).toJS,
    );
  }
  shell.addEventListener(
    "focusin",
    ((web.Event event) {
      toast.pause("focus");
    }).toJS,
  );
  shell.addEventListener(
    "focusout",
    ((web.Event event) {
      toast.resume("focus");
    }).toJS,
  );
  if (!swipeToDismiss) return;
  shell.addEventListener(
    "pointerdown",
    ((web.PointerEvent event) {
      if (toast.closing || !toast.foreground || event.button != 0) {
        return;
      }
      toast.suppressClick = false;
      final target = event.target;
      if (target != null &&
          target.isA<web.Element>() &&
          (target as web.Element).closest(
                "button,a,input,textarea,select,[contenteditable]",
              ) !=
              null) {
        return;
      }
      toast.pointer = event.pointerId;
      toast.startX = event.clientX.toDouble();
      toast.distance = 0;
      toast.pause("drag");
      toast.host.style.setProperty("transition", "none");
    }).toJS,
  );
  shell.addEventListener(
    "pointermove",
    ((web.PointerEvent event) {
      if (toast.pointer != event.pointerId || toast.closing) return;
      toast.distance = event.clientX.toDouble() - toast.startX;
      if (toast.distance.abs() > 6) {
        toast.suppressClick = true;
        if (!shell.hasPointerCapture(event.pointerId)) {
          shell.setPointerCapture(event.pointerId);
        }
      }
      toast.host.style.setProperty(
        "transform",
        "translateX(${toast.distance}px)",
      );
    }).toJS,
  );
  shell.addEventListener(
    "pointerup",
    ((web.PointerEvent event) {
      if (toast.pointer != event.pointerId) return;
      final width = shell.getBoundingClientRect().width.toDouble();
      if (toast.distance.abs() > width * 0.30) {
        removeToast(toast.id);
      } else {
        toast.resetDrag();
      }
    }).toJS,
  );
  shell.addEventListener(
    "pointercancel",
    ((web.PointerEvent event) {
      toast.resetDrag();
    }).toJS,
  );
  shell.addEventListener(
    "pointerleave",
    ((web.PointerEvent event) {
      if (toast.pointer == event.pointerId &&
          !shell.hasPointerCapture(event.pointerId)) {
        toast.resetDrag();
      }
    }).toJS,
  );
  shell.addEventListener(
    "lostpointercapture",
    ((web.Event event) {
      if (!toast.closing && toast.pointer != null) {
        toast.resetDrag();
      }
    }).toJS,
  );
  shell.addEventListener(
    "click",
    ((web.MouseEvent event) {
      if (!toast.suppressClick || event.detail == 0) return;
      toast.suppressClick = false;
      event.preventDefault();
      event.stopImmediatePropagation();
    }).toJS,
    true.toJS,
  );
}

/// [🇬🇧] Dismisses an active toast notification by its [id].
///
/// [🇹🇷] Etkin bir bildirimi [id] değerine göre kapatır.
///
/// [🇮🇳] उसकी [id] के आधार पर एक सक्रिय टोस्ट सूचना बंद करता है।
///
/// Example:
/// ```dart
/// removeToast(toastId);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
void removeToast(String? id) {
  final toast = _toasts[id];
  if (toast == null || toast.closing) return;
  toast.closing = true;
  toast.timer?.cancel();
  toast.timer = null;
  toast.watch.stop();
  toast.shell.setAttribute("inert", "");
  toast.shell.setAttribute("aria-hidden", "true");
  toast.shell.style.setProperty("pointer-events", "none");
  toast.shell.style.setProperty("opacity", "0");
  if (toast.distance.abs() > 6) {
    final direction = toast.distance > 0 ? 1 : -1;
    toast.host.style.setProperty(
      "transition",
      "transform ${toast.animationDuration.inMilliseconds}ms ease",
    );
    toast.host.style.setProperty(
      "transform",
      "translateX(${direction * 100}%)",
    );
  } else {
    final offset = _toastIsTop(toast.position) ? -40 : 40;
    toast.shell.style.setProperty(
      "transform",
      "translateY(${offset}px) scale(0.96)",
    );
  }
  _layoutToasts(toast.position);
  Timer(toast.animationDuration, () {
    if (_toasts[toast.id] != toast) return;
    _unmountOverlay(toast.id);
    toast.shell.remove();
    _toasts.remove(toast.id);
    toast.onClose?.call();
  });
}

/// [🇬🇧] Dismisses all currently visible toast notifications.
///
/// [🇹🇷] Ekranda görünen tüm bildirimleri kapatır.
///
/// [🇮🇳] वर्तमान में दिख रही सभी टोस्ट सूचनाओं को बंद करता है।
///
/// Example:
/// ```dart
/// removeAllToasts();
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
void removeAllToasts() {
  if (!_isCurrentNavigationScope) return;
  for (final id in _toasts.keys.toList()) {
    removeToast(id);
  }
}
