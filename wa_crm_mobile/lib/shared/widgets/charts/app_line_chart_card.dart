import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/shared/widgets/app_badge.dart';
import 'package:wa_crm_mobile/shared/widgets/app_card.dart';

/// Describes one curved line series inside [AppLineChartCard].
class AppLineSeries {
  final String label;
  final Color color;
  final List<double> values;

  const AppLineSeries({
    required this.label,
    required this.color,
    required this.values,
  });
}

/// Reusable multi-series curved area line chart card built with `fl_chart`.
class AppLineChartCard extends StatelessWidget {
  final String title;
  final String? trailingLabel;
  final Widget? headerAction;
  final Widget? footer;
  final String emptyMessage;
  final List<String> xLabels;
  final List<String>? tooltipLabels;
  final List<AppLineSeries> series;
  final double chartHeight;

  const AppLineChartCard({
    super.key,
    required this.title,
    required this.xLabels,
    required this.series,
    this.tooltipLabels,
    this.trailingLabel,
    this.headerAction,
    this.footer,
    this.emptyMessage = 'No data',
    this.chartHeight = 220,
  });

  String _formatNumber(double v) {
    if (v == v.roundToDouble()) return v.toInt().toString();
    return v.toStringAsFixed(1);
  }

  @override
  Widget build(BuildContext context) {
    final pointCount = xLabels.length;
    final hasValues = pointCount > 0 &&
        series.any((s) => s.values.any((v) => v > 0));
    final maxVal = series.fold<double>(
      0,
      (m, s) => s.values.fold<double>(m, (a, b) => math.max(a, b)),
    );
    final maxY = maxVal <= 0 ? 4.0 : (maxVal * 1.25).ceilToDouble();
    final yInterval = maxY <= 4 ? 1.0 : (maxY / 4).ceilToDouble();
    final xInterval = pointCount <= 6 ? 1.0 : (pointCount / 5).ceilToDouble();
    final subtitleColor = AppColors.subtitle(context);
    final gridColor = AppColors.border(context);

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
                            shape: BoxShape.circle,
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
              style: TextStyle(fontSize: 13, color: subtitleColor),
            )
          else
            SizedBox(
              height: chartHeight,
              child: LineChart(
                LineChartData(
                  minX: 0,
                  maxX: math.max(0, pointCount - 1).toDouble(),
                  minY: 0,
                  maxY: maxY,
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: yInterval,
                    getDrawingHorizontalLine: (_) => FlLine(
                      color: gridColor.withValues(alpha: 0.65),
                      strokeWidth: 1,
                      dashArray: const [4, 4],
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  lineTouchData: LineTouchData(
                    enabled: true,
                    handleBuiltInTouches: true,
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipColor: (_) => AppColors.surface(context),
                      tooltipBorder: BorderSide(color: gridColor),
                      tooltipBorderRadius: BorderRadius.circular(10),
                      getTooltipItems: (touchedSpots) {
                        return touchedSpots.map((spot) {
                          final idx = spot.x.toInt();
                          final dateLabel = (tooltipLabels != null &&
                                  idx >= 0 &&
                                  idx < tooltipLabels!.length)
                              ? tooltipLabels![idx]
                              : (idx >= 0 && idx < xLabels.length
                                  ? xLabels[idx]
                                  : '');
                          final s = spot.barIndex < series.length
                              ? series[spot.barIndex]
                              : null;
                          final prefix = spot.barIndex == 0 && dateLabel.isNotEmpty
                              ? '$dateLabel\n'
                              : '';
                          return LineTooltipItem(
                            '$prefix${s?.label ?? ''}: ${_formatNumber(spot.y)}',
                            TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: s?.color ?? Theme.of(context).colorScheme.onSurface,
                            ),
                          );
                        }).toList();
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
                        reservedSize: 30,
                        interval: yInterval,
                        getTitlesWidget: (value, meta) {
                          if (value < 0 || value > maxY) {
                            return const SizedBox.shrink();
                          }
                          return SideTitleWidget(
                            meta: meta,
                            space: 6,
                            child: Text(
                              _formatNumber(value),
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
                        reservedSize: 28,
                        interval: xInterval,
                        getTitlesWidget: (value, meta) {
                          final idx = value.toInt();
                          if (idx < 0 || idx >= xLabels.length) {
                            return const SizedBox.shrink();
                          }
                          return SideTitleWidget(
                            meta: meta,
                            space: 6,
                            child: Text(
                              xLabels[idx],
                              style: TextStyle(
                                fontSize: 10,
                                color: subtitleColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  lineBarsData: series.map((s) {
                    return LineChartBarData(
                      spots: List.generate(
                        math.min(pointCount, s.values.length),
                        (i) => FlSpot(i.toDouble(), math.max(0, s.values[i])),
                      ),
                      isCurved: true,
                      preventCurveOverShooting: true,
                      color: s.color,
                      barWidth: 2.5,
                      isStrokeCapRound: true,
                      dotData: FlDotData(
                        show: pointCount <= 10,
                        getDotPainter: (spot, pct, bar, idx) =>
                            FlDotCirclePainter(
                          radius: 3,
                          color: s.color,
                          strokeWidth: 1.5,
                          strokeColor: AppColors.surface(context),
                        ),
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            s.color.withValues(alpha: 0.22),
                            s.color.withValues(alpha: 0.01),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutCubic,
              ),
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
