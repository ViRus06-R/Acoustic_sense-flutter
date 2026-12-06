import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';

/// Text description of a score series for screen readers.
String describeScoreTrend(List<ScorePoint> pts, double threshold, String span) {
  if (pts.isEmpty) return 'No score data for the $span.';
  final first = pts.first.score;
  final last = pts.last.score;
  final peak = pts.map((p) => p.score).reduce(math.max);
  final above = pts.where((p) => p.score > threshold).length;
  final dir = (last - first).abs() < threshold * 0.05
      ? 'stayed flat around ${Fmt.score(last)}'
      : last > first
      ? 'rose from ${Fmt.score(first)} to ${Fmt.score(last)}'
      : 'fell from ${Fmt.score(first)} to ${Fmt.score(last)}';
  return 'Anomaly score chart, $span. Score $dir, peak ${Fmt.score(peak)}. '
      'Threshold ${Fmt.score(threshold)}; '
      '${above == 0 ? 'no points' : '$above points'} above threshold.';
}

/// Anomaly score line chart: thin teal line with pale fill, light grid,
/// dashed red threshold labelled "thr 0.045", red dots above threshold,
/// and touch tooltips with time and score.
class ScoreChart extends StatelessWidget {
  const ScoreChart({
    super.key,
    required this.points,
    required this.threshold,
    required this.range,
    this.height = 200,
    this.showAxes = true,
    this.label,
  });

  final List<ScorePoint> points;
  final double threshold;
  final TimeRange range;
  final double height;
  final bool showAxes;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final semantic =
        label ?? describeScoreTrend(points, threshold, range.spoken);
    if (points.length < 2) {
      return Semantics(
        label: semantic,
        child: SizedBox(
          height: height,
          child: const Center(
            child: Text('No data for this range', style: AppText.muted),
          ),
        ),
      );
    }
    final maxScore = points.map((p) => p.score).reduce(math.max);
    final maxY = (math.max(maxScore, threshold) * 1.25);
    final minX = points.first.t.millisecondsSinceEpoch.toDouble();
    final maxX = points.last.t.millisecondsSinceEpoch.toDouble();
    final spots = [
      for (final p in points)
        FlSpot(p.t.millisecondsSinceEpoch.toDouble(), p.score),
    ];

    return Semantics(
      label: semantic,
      excludeSemantics: true,
      child: SizedBox(
        height: height,
        child: LineChart(
          LineChartData(
            minX: minX,
            maxX: maxX,
            minY: 0,
            maxY: maxY,
            clipData: const FlClipData.all(),
            gridData: FlGridData(
              drawVerticalLine: false,
              horizontalInterval: maxY / 4,
              getDrawingHorizontalLine: (_) =>
                  const FlLine(color: AppColors.grid, strokeWidth: 1),
            ),
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              show: showAxes,
              topTitles: const AxisTitles(),
              rightTitles: const AxisTitles(),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: showAxes,
                  reservedSize: 40,
                  interval: maxY / 4,
                  getTitlesWidget: (v, meta) => v == meta.max
                      ? const SizedBox.shrink()
                      : SideTitleWidget(
                          meta: meta,
                          child: Text(Fmt.score(v), style: AppText.chartLabel),
                        ),
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: showAxes,
                  reservedSize: 24,
                  interval: math.max(1, (maxX - minX) / 4),
                  getTitlesWidget: (v, meta) {
                    if (v == meta.min || v == meta.max) {
                      return const SizedBox.shrink();
                    }
                    final t = DateTime.fromMillisecondsSinceEpoch(v.toInt());
                    final text = range == TimeRange.d7 || range == TimeRange.d30
                        ? Fmt.shortDate(t)
                        : Fmt.time(t);
                    return SideTitleWidget(
                      meta: meta,
                      child: Text(text, style: AppText.chartLabel),
                    );
                  },
                ),
              ),
            ),
            extraLinesData: ExtraLinesData(
              horizontalLines: [
                HorizontalLine(
                  y: threshold,
                  color: AppColors.danger,
                  strokeWidth: 1.2,
                  dashArray: const [6, 4],
                  label: HorizontalLineLabel(
                    show: true,
                    alignment: Alignment.topRight,
                    padding: const EdgeInsets.only(right: 4, bottom: 2),
                    style: AppText.chartLabel.copyWith(
                      color: AppColors.dangerDark,
                      fontWeight: FontWeight.w600,
                    ),
                    labelResolver: (_) => Fmt.thr(threshold),
                  ),
                ),
              ],
            ),
            lineTouchData: LineTouchData(
              handleBuiltInTouches: true,
              getTouchedSpotIndicator: (bar, idx) => [
                for (final _ in idx)
                  const TouchedSpotIndicatorData(
                    FlLine(color: AppColors.border, strokeWidth: 1),
                    FlDotData(show: true),
                  ),
              ],
              touchTooltipData: LineTouchTooltipData(
                getTooltipColor: (_) => AppColors.navy,
                tooltipBorderRadius: BorderRadius.circular(8),
                fitInsideHorizontally: true,
                fitInsideVertically: true,
                getTooltipItems: (spots) => [
                  for (final s in spots)
                    LineTooltipItem(
                      '${Fmt.dateTime(DateTime.fromMillisecondsSinceEpoch(s.x.toInt()))}\n',
                      AppText.chartLabel.copyWith(color: AppColors.white),
                      children: [
                        TextSpan(
                          text: 'Score ${Fmt.score(s.y)}',
                          style: AppText.label.copyWith(
                            color: s.y > threshold
                                ? const Color(0xFFFF9EA1)
                                : AppColors.white,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            lineBarsData: [
              LineChartBarData(
                spots: spots,
                isCurved: true,
                curveSmoothness: 0.15,
                preventCurveOverShooting: true,
                color: AppColors.teal,
                barWidth: 1.8,
                isStrokeCapRound: true,
                belowBarData: BarAreaData(
                  show: true,
                  color: AppColors.tealFill,
                ),
                dotData: FlDotData(
                  show: true,
                  checkToShowDot: (spot, _) => spot.y > threshold,
                  getDotPainter: (spot, _, _, _) => FlDotCirclePainter(
                    radius: 2.6,
                    color: AppColors.danger,
                    strokeWidth: 0,
                  ),
                ),
              ),
            ],
          ),
          duration: const Duration(milliseconds: 250),
        ),
      ),
    );
  }
}

/// Mini sparkline for cards.
class Sparkline extends StatelessWidget {
  const Sparkline({
    super.key,
    required this.values,
    required this.threshold,
    required this.color,
    this.height = 36,
  });

  final List<double> values;
  final double threshold;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    if (values.length < 2) return SizedBox(height: height);
    final maxY = math.max(values.reduce(math.max), threshold) * 1.15;
    return ExcludeSemantics(
      child: SizedBox(
        height: height,
        child: LineChart(
          LineChartData(
            minY: 0,
            maxY: maxY,
            gridData: const FlGridData(show: false),
            titlesData: const FlTitlesData(show: false),
            borderData: FlBorderData(show: false),
            lineTouchData: const LineTouchData(enabled: false),
            extraLinesData: ExtraLinesData(
              horizontalLines: [
                HorizontalLine(
                  y: threshold,
                  color: AppColors.danger.withValues(alpha: 0.6),
                  strokeWidth: 0.8,
                  dashArray: const [3, 3],
                ),
              ],
            ),
            lineBarsData: [
              LineChartBarData(
                spots: [
                  for (var i = 0; i < values.length; i++)
                    FlSpot(i.toDouble(), values[i]),
                ],
                isCurved: true,
                preventCurveOverShooting: true,
                color: color,
                barWidth: 1.5,
                dotData: const FlDotData(show: false),
                belowBarData: BarAreaData(
                  show: true,
                  color: color.withValues(alpha: 0.12),
                ),
              ),
            ],
          ),
          duration: Duration.zero,
        ),
      ),
    );
  }
}

/// Generic time series line (RSSI, uptime).
class MetricLineChart extends StatelessWidget {
  const MetricLineChart({
    super.key,
    required this.times,
    required this.values,
    required this.range,
    required this.semanticLabel,
    this.minY,
    this.maxY,
    this.unit = '',
    this.color = AppColors.teal,
    this.height = 160,
    this.referenceY,
    this.referenceLabel,
    this.step = false,
  });

  final List<DateTime> times;
  final List<double> values;
  final TimeRange range;
  final String semanticLabel;
  final double? minY;
  final double? maxY;
  final String unit;
  final Color color;
  final double height;
  final double? referenceY;
  final String? referenceLabel;
  final bool step;

  @override
  Widget build(BuildContext context) {
    if (values.length < 2) {
      return SizedBox(
        height: height,
        child: const Center(child: Text('No data', style: AppText.muted)),
      );
    }
    final lo = minY ?? values.reduce(math.min) - 5;
    final hi = maxY ?? values.reduce(math.max) + 5;
    final minX = times.first.millisecondsSinceEpoch.toDouble();
    final maxX = times.last.millisecondsSinceEpoch.toDouble();
    return Semantics(
      label: semanticLabel,
      excludeSemantics: true,
      child: SizedBox(
        height: height,
        child: LineChart(
          LineChartData(
            minX: minX,
            maxX: maxX,
            minY: lo,
            maxY: hi,
            gridData: FlGridData(
              drawVerticalLine: false,
              horizontalInterval: (hi - lo) / 4,
              getDrawingHorizontalLine: (_) =>
                  const FlLine(color: AppColors.grid, strokeWidth: 1),
            ),
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              topTitles: const AxisTitles(),
              rightTitles: const AxisTitles(),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 40,
                  interval: (hi - lo) / 4,
                  getTitlesWidget: (v, meta) => v == meta.max
                      ? const SizedBox.shrink()
                      : SideTitleWidget(
                          meta: meta,
                          child: Text(
                            '${v.round()}$unit',
                            style: AppText.chartLabel,
                          ),
                        ),
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 24,
                  interval: math.max(1, (maxX - minX) / 4),
                  getTitlesWidget: (v, meta) {
                    if (v == meta.min || v == meta.max) {
                      return const SizedBox.shrink();
                    }
                    final t = DateTime.fromMillisecondsSinceEpoch(v.toInt());
                    return SideTitleWidget(
                      meta: meta,
                      child: Text(
                        range == TimeRange.d7 || range == TimeRange.d30
                            ? Fmt.shortDate(t)
                            : Fmt.time(t),
                        style: AppText.chartLabel,
                      ),
                    );
                  },
                ),
              ),
            ),
            extraLinesData: referenceY == null
                ? const ExtraLinesData()
                : ExtraLinesData(
                    horizontalLines: [
                      HorizontalLine(
                        y: referenceY!,
                        color: AppColors.warning,
                        strokeWidth: 1,
                        dashArray: const [5, 4],
                        label: HorizontalLineLabel(
                          show: referenceLabel != null,
                          alignment: Alignment.topRight,
                          style: AppText.chartLabel.copyWith(
                            color: AppColors.warningDark,
                          ),
                          labelResolver: (_) => referenceLabel ?? '',
                        ),
                      ),
                    ],
                  ),
            lineTouchData: LineTouchData(
              touchTooltipData: LineTouchTooltipData(
                getTooltipColor: (_) => AppColors.navy,
                fitInsideHorizontally: true,
                getTooltipItems: (spots) => [
                  for (final s in spots)
                    LineTooltipItem(
                      '${Fmt.dateTime(DateTime.fromMillisecondsSinceEpoch(s.x.toInt()))}\n${s.y.toStringAsFixed(0)}$unit',
                      AppText.chartLabel.copyWith(color: AppColors.white),
                    ),
                ],
              ),
            ),
            lineBarsData: [
              LineChartBarData(
                spots: [
                  for (var i = 0; i < values.length; i++)
                    FlSpot(
                      times[i].millisecondsSinceEpoch.toDouble(),
                      values[i],
                    ),
                ],
                isStepLineChart: step,
                color: color,
                barWidth: 1.6,
                dotData: const FlDotData(show: false),
                belowBarData: BarAreaData(
                  show: true,
                  color: color.withValues(alpha: 0.12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Simple vertical bar chart for reports.
class SimpleBarChart extends StatelessWidget {
  const SimpleBarChart({
    super.key,
    required this.labels,
    required this.values,
    required this.semanticLabel,
    this.height = 180,
    this.decimals = 0,
  });

  final List<String> labels;
  final List<double> values;
  final String semanticLabel;
  final double height;
  final int decimals;

  @override
  Widget build(BuildContext context) {
    if (values.isEmpty) {
      return SizedBox(
        height: height,
        child: const Center(child: Text('No data', style: AppText.muted)),
      );
    }
    final maxY = values.reduce(math.max) * 1.2;
    return Semantics(
      label: semanticLabel,
      excludeSemantics: true,
      child: SizedBox(
        height: height,
        child: BarChart(
          BarChartData(
            maxY: maxY <= 0 ? 1 : maxY,
            gridData: FlGridData(
              drawVerticalLine: false,
              getDrawingHorizontalLine: (_) =>
                  const FlLine(color: AppColors.grid, strokeWidth: 1),
            ),
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              topTitles: const AxisTitles(),
              rightTitles: const AxisTitles(),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 40,
                  getTitlesWidget: (v, meta) => v == meta.max
                      ? const SizedBox.shrink()
                      : SideTitleWidget(
                          meta: meta,
                          child: Text(
                            v.toStringAsFixed(decimals),
                            style: AppText.chartLabel,
                          ),
                        ),
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 26,
                  getTitlesWidget: (v, meta) {
                    final i = v.toInt();
                    if (i < 0 || i >= labels.length) {
                      return const SizedBox.shrink();
                    }
                    return SideTitleWidget(
                      meta: meta,
                      child: Text(labels[i], style: AppText.chartLabel),
                    );
                  },
                ),
              ),
            ),
            barTouchData: BarTouchData(
              touchTooltipData: BarTouchTooltipData(
                getTooltipColor: (_) => AppColors.navy,
                getTooltipItem: (g, _, rod, _) => BarTooltipItem(
                  '${labels[g.x]}\n${rod.toY.toStringAsFixed(decimals)}',
                  AppText.chartLabel.copyWith(color: AppColors.white),
                ),
              ),
            ),
            barGroups: [
              for (var i = 0; i < values.length; i++)
                BarChartGroupData(
                  x: i,
                  barRods: [
                    BarChartRodData(
                      toY: values[i],
                      width: 14,
                      color: AppColors.teal,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(4),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 1h / 24h / 7d / 30d chips; the active chip is filled light teal.
class RangeChips extends StatelessWidget {
  const RangeChips({
    super.key,
    required this.selected,
    required this.onChanged,
    this.options = TimeRange.values,
  });

  final TimeRange selected;
  final ValueChanged<TimeRange> onChanged;
  final List<TimeRange> options;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: AppSpacing.sm,
    children: [
      for (final r in options)
        ChoiceChip(
          label: Text(r.label),
          selected: r == selected,
          showCheckmark: false,
          onSelected: (_) => onChanged(r),
          tooltip: 'Show ${r.spoken}',
        ),
    ],
  );
}
