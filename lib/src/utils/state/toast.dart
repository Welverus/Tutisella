import '../core/block.dart';
import '../../decoration.dart';
import 'toast_position.dart';
import 'reactive_server.dart'
    if (dart.library.js_interop) 'reactive_web.dart'
    as platform;
export 'toast_position.dart';
export 'reactive_server.dart'
    if (dart.library.js_interop) 'reactive_web.dart'
    show showToast, removeToast, removeAllToasts;

String? _messageToast(
  String message,
  String color, {
  required ToastPosition position,
  required Duration duration,
}) {
  return platform.showToast(
    content: Block(tag: "span", text: message),
    position: position,
    duration: duration,
    decoration: Decoration(raw: {"border-left": "4px solid $color"}),
  );
}

String? showSuccessToast(
  String message, {
  ToastPosition position = ToastPosition.bottomCenter,
  Duration duration = const Duration(seconds: 5),
}) {
  return _messageToast(
    message,
    "#22C55E",
    position: position,
    duration: duration,
  );
}

String? showErrorToast(
  String message, {
  ToastPosition position = ToastPosition.bottomCenter,
  Duration duration = const Duration(seconds: 5),
}) {
  return _messageToast(
    message,
    "#EF4444",
    position: position,
    duration: duration,
  );
}

String? showWarningToast(
  String message, {
  ToastPosition position = ToastPosition.bottomCenter,
  Duration duration = const Duration(seconds: 5),
}) {
  return _messageToast(
    message,
    "#F59E0B",
    position: position,
    duration: duration,
  );
}

String? showInfoToast(
  String message, {
  ToastPosition position = ToastPosition.bottomCenter,
  Duration duration = const Duration(seconds: 5),
}) {
  return _messageToast(
    message,
    "#3B82F6",
    position: position,
    duration: duration,
  );
}
