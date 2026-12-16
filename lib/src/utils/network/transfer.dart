class TransferException implements Exception {
  final int statusCode;
  final String message;
  const TransferException(this.statusCode, this.message);
  @override
  String toString() => "[$statusCode] $message";
}
