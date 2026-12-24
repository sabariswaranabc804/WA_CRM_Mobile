import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/shared/widgets/app_badge.dart';
import 'package:wa_crm_mobile/shared/widgets/app_card.dart';

/// Describes a series (bar color + legend label) inside [AppBarChartCard].
class AppBarSeries {
  final String label;
  final Color color;

  const AppBarSeries({
    required this.label,
    required this.color,
  });
}

/// Describes one x-axis category and its values (matching `series.length`).
class AppBarGroup {
  final String label;
  final List<double> values;
  final String? tooltipTitle;

  const AppBarGroup({
    required this.label,
    required this.values,
    this.tooltipTitle,
  });
}

/// Reusable single or grouped bar chart card built with `fl_chart`.
///
/// Automatically scrolls horizontally when there are more than 5 groups so
/// category labels stay readable on mobile screens.
class AppBarChartCard extends StatelessWidget {
  final String title;
  final String? trailingLabel;
  final Widget? headerAction;
  final Widget? footer;
  final String emptyMessage;
  final List<AppBarSeries> series;
  final List<AppBarGroup> groups;
  final String unitSuffix;
  final double chartHeight;

  const AppBarChartCard({
    super.key,
    required this.title,
    required this.series,
    required this.groups,
    this.trailingLabel,
    this.headerAction,
    this.footer,
    this.emptyMessage = 'No data',
    this.unitSuffix = '',
    this.chartHeight = 220,
  });

  String _formatNumber(double v) {
    if (v == v.roundToDouble()) return v.toInt().toString();
    return v.toStringAsFixed(1);
  }

  String _shortLabel(String text) {
    final trimmed = text.trim();
    if (trimmed.length <= 10) return trimmed;
    return '${trimmed.substring(0, 9)}…';
  }

  @override
  Widget build(BuildContext context) {
    final hasValues =
        groups.isNotEmpty && groups.any((g) => g.values.any((v) => v > 0));
    final maxVal = groups.fold<double>(0, (m, g) {
      final gm = g.values.fold<double>(0, (a, b) => math.max(a, b));
      return math.max(m, gm);
    });
    final maxY = maxVal <= 0 ? 10.0 : (maxVal * 1.22).ceilToDouble();
    final interval = maxY <= 4 ? 1.0 : (maxY / 4).ceilToDouble();
    final barWidth = series.length == 1
        ? 18.0
        : (series.length == 2 ? 12.0 : 9.0);
    final shouldScroll = groups.length > 5;
    final subtitleColor = AppColors.subtitle(context);
    final gridColor = AppColors.border(context);

    final chartWidget = BarChart(
      BarChartData(
        maxY: maxY,
        alignment: BarChartAlignment.spaceAround,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: interval,
          getDrawingHorizontalLine: (_) => FlLine(
            color: gridColor.withValues(alpha: 0.65),
            strokeWidth: 1,
            dashArray: const [4, 4],
          ),
        ),
        borderData: FlBorderData(show: false),
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            getTooltipColor: (_) => AppColors.surface(context),
            tooltipBorder: BorderSide(color: AppColors.border(context)),
            tooltipBorderRadius: BorderRadius.circular(10),
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              if (groupIndex < 0 || groupIndex >= groups.length) return null;
              final g = groups[groupIndex];
              final s = rodIndex < series.length ? series[rodIndex] : null;
              final titleText = g.tooltipTitle ?? g.label;
              final seriesPrefix =
                  s != null && series.length > 1 ? '${s.label}: ' : '';
              return BarTooltipItem(
                '$titleText\n',
                TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                children: [
                  TextSpan(
                    text: '$seriesPrefix${_formatNumber(rod.toY)}$unitSuffix',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: s?.color ?? AppColors.accent(context),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 36,
              interval: interval,
              getTitlesWidget: (value, meta) {
                if (value < 0 || value > maxY) return const SizedBox.shrink();
                return SideTitleWidget(
                  meta: meta,
                  space: 6,
                  child: Text(
                    '${_formatNumber(value)}$unitSuffix',
                    style: TextStyle(
                      fontSize: 10.5,
                      color: subtitleColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              },
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32,
              getTitlesWidget: (value, meta) {
                final idx = value.toInt();
                if (idx < 0 || idx >= groups.length) {
                  return const SizedBox.shrink();
                }
                return SideTitleWidget(
                  meta: meta,
                  space: 6,
                  child: Text(
                    _shortLabel(groups[idx].label),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10.5,
                      color: subtitleColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        barGroups: List.generate(groups.length, (i) {
          final g = groups[i];
          return BarChartGroupData(
            x: i,
            barsSpace: 4,
            barRods: List.generate(series.length, (si) {
              final raw = si < g.values.length ? g.values[si] : 0.0;
              final val = raw < 0 ? 0.0 : raw;
              return BarChartRodData(
                toY: val,
                color: series[si].color,
                width: barWidth,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(6),
                ),
              );
            }),
          );
        }),
      ),
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
    );

    return AppCard(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (trailingLabel != null && trailingLabel!.isNotEmpty) ...[
                AppBadge(label: trailingLabel!),
                if (headerAction != null) const SizedBox(width: AppSpacing.xs),
              ],
              ?headerAction,
            ],
          ),
          if (series.length > 1 && hasValues) ...[
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.md,
              runSpacing: 4,
              children: series
                  .map(
                    (s) => Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color: s.color,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          s.label,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: subtitleColor,
                          ),
                        ),
                      ],
                    ),
                  )
                  .toList(),
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          if (!hasValues)
            Text(
              emptyMessage,
              style: TextStyle(
                fontSize: 13,
                color: subtitleColor,
              ),
            )
          else if (shouldScroll)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: math.max(
                  MediaQuery.of(context).size.width - 72,
                  groups.length * (series.length == 1 ? 68.0 : 84.0),
                ),
                height: chartHeight,
                child: chartWidget,
              ),
            )
          else
            SizedBox(
              height: chartHeight,
              child: chartWidget,
            ),
          if (footer != null) ...[
            const SizedBox(height: AppSpacing.md),
            footer!,
          ],
        ],
      ),
    );
  }
}
