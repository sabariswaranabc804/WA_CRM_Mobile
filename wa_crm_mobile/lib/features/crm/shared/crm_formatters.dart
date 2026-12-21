import 'package:intl/intl.dart';

/// Shared CRM formatting helpers reused across 2+ CRM sub-modules.
class CrmFormatters {
  CrmFormatters._();

  static final NumberFormat _inrCompact = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );

  /// Formats integer paise from backend into INR (`₹5,000`).
  static String formatPaise(num? paise) {
    final value = (paise ?? 0) / 100;
    return _inrCompact.format(value);
  }

  /// Formats a date range as `YYYY-MM-DD` for CRM query parameters.
  static String toIsoDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }
}

/// Supported CRM dashboard & report period presets.
enum CrmPeriod {
  thisMonth('This month'),
  lastMonth('Last month'),
  last7Days('Last 7 days'),
  last30Days('Last 30 days'),
  last90Days('Last 90 days'),
  thisQuarter('This quarter'),
  thisYear('This year');

  final String label;
  const CrmPeriod(this.label);

  ({DateTime from, DateTime to}) dateRange([DateTime? reference]) {
    final now = reference ?? DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    switch (this) {
      case CrmPeriod.thisMonth:
        return (from: DateTime(today.year, today.month, 1), to: today);
      case CrmPeriod.lastMonth:
        final firstPrev = DateTime(today.year, today.month - 1, 1);
        final lastPrev = DateTime(today.year, today.month, 0);
        return (from: firstPrev, to: lastPrev);
      case CrmPeriod.last7Days:
        return (from: today.subtract(const Duration(days: 6)), to: today);
      case CrmPeriod.last30Days:
        return (from: today.subtract(const Duration(days: 29)), to: today);
      case CrmPeriod.last90Days:
        return (from: today.subtract(const Duration(days: 89)), to: today);
      case CrmPeriod.thisQuarter:
        final qStartMonth = ((today.month - 1) ~/ 3) * 3 + 1;
        return (from: DateTime(today.year, qStartMonth, 1), to: today);
      case CrmPeriod.thisYear:
        return (from: DateTime(today.year, 1, 1), to: today);
    }
  }
}
