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

/// [🇬🇧] Displays a green success toast notification at the selected screen position.
///
/// [🇹🇷] Seçilen ekran konumunda yeşil bir başarı bildirimi gösterir.
///
/// [🇮🇳] चुनी हुई स्क्रीन स्थिति पर एक हरा सफलता टोस्ट दिखाता है।
///
/// Example:
/// ```dart
/// showSuccessToast("Saved successfully.");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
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

/// [🇬🇧] Displays a red error toast notification at the selected screen position.
///
/// [🇹🇷] Seçilen ekran konumunda kırmızı bir hata bildirimi gösterir.
///
/// [🇮🇳] चुनी हुई स्क्रीन स्थिति पर एक लाल त्रुटि टोस्ट दिखाता है।
///
/// Example:
/// ```dart
/// showErrorToast("Something went wrong.");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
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

/// [🇬🇧] Displays an amber warning toast notification at the selected screen position.
///
/// [🇹🇷] Seçilen ekran konumunda sarı bir uyarı bildirimi gösterir.
///
/// [🇮🇳] चुनी हुई स्क्रीन स्थिति पर एक पीला चेतावनी टोस्ट दिखाता है।
///
/// Example:
/// ```dart
/// showWarningToast("Check your input.");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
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

/// [🇬🇧] Displays a blue informational toast notification at the selected screen position.
///
/// [🇹🇷] Seçilen ekran konumunda mavi bir bilgilendirme bildirimi gösterir.
///
/// [🇮🇳] चुनी हुई स्क्रीन स्थिति पर एक नीला जानकारी टोस्ट दिखाता है।
///
/// Example:
/// ```dart
/// showInfoToast("New update available.");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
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
