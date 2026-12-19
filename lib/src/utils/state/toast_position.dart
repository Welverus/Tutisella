/// [🇬🇧] Screen anchor positions supported when displaying toast notifications.
///
/// [🇹🇷] Bildirim (toast) gösterilirken desteklenen ekran konumlarıdır.
///
/// [🇮🇳] टोस्ट सूचनाएँ दिखाते समय समर्थित स्क्रीन स्थितियाँ हैं।
///
/// Example:
/// ```dart
/// showSuccessToast("Saved!", position: ToastPosition.topRight);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
enum ToastPosition {
  topLeft,
  topCenter,
  topRight,
  bottomLeft,
  bottomCenter,
  bottomRight,
}
