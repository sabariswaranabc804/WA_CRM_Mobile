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
  static final RegExp _e164Digits = RegExp(r'^\+[1-9]\d{6,14}$');
  static final RegExp _digitsOnly = RegExp(r'^\d{7,15}$');

  /// Parses comma-, newline-, or tab-separated international/local phone numbers.
  /// Spaces alone are NOT treated as separators so concatenated numbers fail.
  static BulkPhoneParseResult parseBulk(
    String input, {
    String defaultCountryCode = '+91',
  }) {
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
      final normalized = normalizePhone(
        token,
        defaultCountryCode: defaultCountryCode,
      );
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

  /// Normalizes any valid international/E.164 phone number (7–15 digits)
  /// or local 10-digit Indian mobile number to `+<digits>`.
  /// Returns `null` if invalid (including concatenated numbers > 15 digits
  /// or tokens with stray letters).
  static String? normalizePhone(
    String raw, {
    String defaultCountryCode = '+91',
  }) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;

    // Strip common visual formatting characters but preserve '+' and digits.
    final cleaned = trimmed.replaceAll(RegExp(r'[\s\-().]'), '');

    // Reject if multiple spaces were used to concatenate two numbers:
    // e.g. "9876543210 9123456789" -> cleaned has 20 digits -> rejected by E.164 max 15.
    if (cleaned.startsWith('+')) {
      return _e164Digits.hasMatch(cleaned) ? cleaned : null;
    }

    if (cleaned.startsWith('00')) {
      final asPlus = '+${cleaned.substring(2)}';
      return _e164Digits.hasMatch(asPlus) ? asPlus : null;
    }

    if (!_digitsOnly.hasMatch(cleaned)) {
      return null;
    }

    // 10-digit Indian mobile without country code.
    if (cleaned.length == 10 &&
        defaultCountryCode == '+91' &&
        _indian10Digit.hasMatch(cleaned)) {
      return '+91$cleaned';
    }

    // 10-digit local number with custom default country code.
    if (cleaned.length == 10 && !cleaned.startsWith('0')) {
      final prefix = defaultCountryCode.startsWith('+')
          ? defaultCountryCode
          : '+$defaultCountryCode';
      final candidate = '$prefix$cleaned';
      if (_e164Digits.hasMatch(candidate)) {
        return candidate;
      }
    }

    // Already includes country code (e.g. 919876543210, 14155552671, 447911123456).
    final withPlus = '+$cleaned';
    return _e164Digits.hasMatch(withPlus) ? withPlus : null;
  }

  /// Backward-compatible alias for Indian mobile normalization.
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
