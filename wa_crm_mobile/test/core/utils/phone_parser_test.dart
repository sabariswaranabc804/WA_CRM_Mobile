import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/core/utils/phone_parser.dart';

void main() {
  test('PhoneParser.parseBulk normalizes valid Indian mobile formats', () {
    final res = PhoneParser.parseBulk(
      '+917654354659, 917634654356\n7656876537\t9876543210',
    );
    expect(res.validNumbers, [
      '+917654354659',
      '+917634654356',
      '+917656876537',
      '+919876543210',
    ]);
    expect(res.invalidTokens, isEmpty);
    expect(res.duplicateNumbers, isEmpty);
    expect(res.hasErrors, isFalse);
  });

  test('PhoneParser.parseBulk rejects space-concatenated numbers and detects duplicates', () {
    final res = PhoneParser.parseBulk(
      '7654354659 9876543210, +917654354659, 7654354659, 12345',
    );
    expect(res.validNumbers, ['+917654354659']);
    expect(res.invalidTokens, ['7654354659 9876543210', '12345']);
    expect(res.duplicateNumbers, ['+917654354659']);
    expect(res.hasErrors, isTrue);
  });

  test('PhoneParser.parseBulk accepts international E.164 numbers', () {
    final res = PhoneParser.parseBulk(
      '+14155552671, +447911123456\n+971501234567\t6581234567',
    );
    expect(res.validNumbers, [
      '+14155552671',
      '+447911123456',
      '+971501234567',
      '+916581234567',
    ]);
    expect(res.invalidTokens, isEmpty);
    expect(res.duplicateNumbers, isEmpty);
    expect(res.hasErrors, isFalse);
  });
}
