/// Thrown when the HN Algolia items endpoint returns a non-success status.
class HnApiException implements Exception {
  HnApiException({required this.statusCode, required this.message});

  final int statusCode;
  final String message;

  @override
  String toString() => 'HnApiException($statusCode): $message';
}
