/// Shared string checks for forms and parsing (no Flutter dependency).
abstract final class StringValidators {
  static bool isBlank(String? value) {
    return value == null || value.trim().isEmpty;
  }

  /// Positive integer suitable for an HN item id field.
  static bool isValidItemIdInput(String? raw) {
    if (isBlank(raw)) {
      return false;
    }
    final n = int.tryParse(raw!.trim());
    return n != null && n > 0;
  }
}
