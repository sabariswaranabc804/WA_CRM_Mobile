import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/shared/widgets/app_badge.dart';
import 'package:wa_crm_mobile/shared/widgets/app_card.dart';

/// Data model for a single slice in [AppPieChartCard].
class AppPieSlice {
  final String label;
  final double value;
  final Color color;
  final IconData icon;
  final String? subtitle;

  const AppPieSlice({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
    this.subtitle,
  });
}

/// Reusable badge-style pie chart card built with `fl_chart`.
///
/// Renders percentage labels inside slices, circular icon badges along the
/// slice border, smooth touch-to-expand interactivity, and a legend below.
class AppPieChartCard extends StatefulWidget {
  final String title;
  final String? trailingLabel;
  final Widget? headerAction;
  final Widget? footer;
  final String emptyMessage;
  final List<AppPieSlice> slices;
  final int maxVisibleSlices;
  final double chartHeight;

  const AppPieChartCard({
    super.key,
    required this.title,
    required this.slices,
    this.trailingLabel,
    this.headerAction,
    this.footer,
    this.emptyMessage = 'No data',
    this.maxVisibleSlices = 5,
    this.chartHeight = 220,
  });

  @override
  State<AppPieChartCard> createState() => _AppPieChartCardState();
}

class _AppPieChartCardState extends State<AppPieChartCard> {
  int _touchedIndex = -1;

  List<AppPieSlice> _preparedSlices() {
    final positive = widget.slices.where((s) => s.value > 0).toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    if (positive.length <= widget.maxVisibleSlices) return positive;

    final kept = positive.take(widget.maxVisibleSlices - 1).toList();
    final rest = positive.skip(widget.maxVisibleSlices - 1).toList();
    final otherSum = rest.fold<double>(0, (sum, s) => sum + s.value);
    kept.add(
      AppPieSlice(
        label: 'Other (${rest.length})',
        value: otherSum,
        color: AppColors.neutral,
        icon: Icons.more_horiz_rounded,
      ),
    );
    return kept;
  }

  @override
  Widget build(BuildContext context) {
    final slices = _preparedSlices();
    final total = slices.fold<double>(0, (sum, s) => sum + s.value);

    return AppCard(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  widget.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (widget.trailingLabel != null &&
                  widget.trailingLabel!.isNotEmpty) ...[
                AppBadge(label: widget.trailingLabel!),
                if (widget.headerAction != null)
                  const SizedBox(width: AppSpacing.xs),
              ],
              ?widget.headerAction,
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (slices.isEmpty || total <= 0)
            Text(
              widget.emptyMessage,
              style: TextStyle(
                fontSize: 13,
                color: AppColors.subtitle(context),
              ),
            )
          else ...[
            SizedBox(
              height: widget.chartHeight,
              child: PieChart(
                PieChartData(
                  pieTouchData: PieTouchData(
                    touchCallback: (event, response) {
                      if (!event.isInterestedForInteractions ||
                          response == null ||
                          response.touchedSection == null) {
                        if (_touchedIndex != -1) {
                          setState(() => _touchedIndex = -1);
                        }
                        return;
                      }
                      final idx = response.touchedSection!.touchedSectionIndex;
                      if (idx != _touchedIndex) {
                        setState(() => _touchedIndex = idx);
                      }
                    },
                  ),
                  borderData: FlBorderData(show: false),
                  sectionsSpace: 2,
                  centerSpaceRadius: 0,
                  sections: List.generate(slices.length, (i) {
                    final slice = slices[i];
                    final isTouched = i == _touchedIndex;
                    final pct = (slice.value / total) * 100;
                    final radius = isTouched ? 86.0 : 76.0;
                    final badgeSize = isTouched ? 38.0 : 32.0;
                    final showTitle = pct >= 7;

                    return PieChartSectionData(
                      color: slice.color,
                      value: slice.value,
                      title: showTitle ? '${pct.toStringAsFixed(0)}%' : '',
                      radius: radius,
                      titlePositionPercentageOffset: 0.52,
                      titleStyle: TextStyle(
                        fontSize: isTouched ? 14 : 12,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        shadows: const [
                          Shadow(color: Color(0x55000000), blurRadius: 3),
                        ],
                      ),
                      badgeWidget: _SliceBadge(
                        icon: slice.icon,
                        color: slice.color,
                        size: badgeSize,
                        isHighlighted: isTouched,
                      ),
                      badgePositionPercentageOffset: 0.98,
                    );
                  }),
                ),
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            ...slices.map((s) {
              final pct = (s.value / total) * 100;
              final formattedVal = s.value == s.value.roundToDouble()
                  ? s.value.toInt().toString()
                  : s.value.toStringAsFixed(1);
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: s.color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (s.subtitle != null && s.subtitle!.isNotEmpty)
                            Text(
                              s.subtitle!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11.5,
                                color: AppColors.subtitle(context),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      '$formattedVal (${pct.toStringAsFixed(0)}%)',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.subtitle(context),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
          if (widget.footer != null) ...[
            const SizedBox(height: AppSpacing.sm),
            widget.footer!,
          ],
        ],
      ),
    );
  }
}

class _SliceBadge extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final bool isHighlighted;

  const _SliceBadge({
    required this.icon,
    required this.color,
    required this.size,
    required this.isHighlighted,
  });

  @override
  Widget build(BuildContext context) {
    final bg = AppColors.surface(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg,
        shape: BoxShape.circle,
        border: Border.all(
          color: isHighlighted ? color : AppColors.border(context),
          width: isHighlighted ? 2.2 : 1.4,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x28000000),
            offset: Offset(0, 2),
            blurRadius: 4,
          ),
        ],
      ),
      child: Center(
        child: Icon(
          icon,
          size: size * 0.52,
          color: color,
        ),
      ),
    );
  }
}
