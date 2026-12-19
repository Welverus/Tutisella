/// [🇬🇧] Exception representing an HTTP data transfer error with status code and message.
///
/// [🇹🇷] Durum kodu ve ileti içeren HTTP veri aktarım hatasını temsil eden istisnadır.
///
/// [🇮🇳] स्थिति कोड और संदेश के साथ HTTP डेटा ट्रांसफ़र त्रुटि को दर्शाने वाला अपवाद है।
///
/// Example:
/// ```dart
/// throw const TransferException(400, "Invalid request");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class TransferException implements Exception {
  final int statusCode;
  final String message;
  const TransferException(this.statusCode, this.message);
  @override
  String toString() => "[$statusCode] $message";
}
