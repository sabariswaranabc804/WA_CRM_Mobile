class BulkPhoneParseResult {
  final List<String> validNumbers;
  final List<String> invalidTokens;
  final List<String> duplicateNumbers;

  const BulkPhoneParseResult({
    this.validNumbers = const [],
    this.invalidTokens = const [],
    this.duplicateNumbers = const [],
  });

  bool get hasErrors =>
      invalidTokens.isNotEmpty || duplicateNumbers.isNotEmpty;
}

class PhoneParser {
  PhoneParser._();

  static final RegExp _separatorPattern = RegExp(r'[,\r\n\t]+');
  static final RegExp _indian10Digit = RegExp(r'^[6-9]\d{9}$');

  /// Parses comma-, newline-, or tab-separated Indian mobile numbers.
  /// Spaces alone are NOT treated as separators so concatenated numbers fail.
  static BulkPhoneParseResult parseBulk(String input) {
    if (input.trim().isEmpty) {
      return const BulkPhoneParseResult();
    }

    final tokens = input
        .split(_separatorPattern)
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty);

    final valid = <String>[];
    final invalid = <String>[];
    final duplicates = <String>[];
    final seen = <String>{};

    for (final token in tokens) {
      final normalized = normalizeIndianMobile(token);
      if (normalized == null) {
        invalid.add(token);
      } else if (!seen.add(normalized)) {
        duplicates.add(normalized);
      } else {
        valid.add(normalized);
      }
    }

    return BulkPhoneParseResult(
      validNumbers: valid,
      invalidTokens: invalid,
      duplicateNumbers: duplicates,
    );
  }

  /// Normalizes `+91XXXXXXXXXX`, `91XXXXXXXXXX`, or `XXXXXXXXXX` (6-9 start)
  /// to `+91XXXXXXXXXX`. Returns `null` if invalid.
  static String? normalizeIndianMobile(String raw) {
    final cleaned = raw.trim().replaceAll(RegExp(r'[\s\-()]'), '');
    if (cleaned.startsWith('+91')) {
      final rest = cleaned.substring(3);
      return _indian10Digit.hasMatch(rest) ? '+91$rest' : null;
    }
    if (cleaned.startsWith('91') && cleaned.length == 12) {
      final rest = cleaned.substring(2);
      return _indian10Digit.hasMatch(rest) ? '+91$rest' : null;
    }
    if (_indian10Digit.hasMatch(cleaned)) {
      return '+91$cleaned';
    }
    return null;
  }
}
