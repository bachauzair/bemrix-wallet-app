import 'dart:ui';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:iconsax/iconsax.dart';
import 'package:fintech_wallet/core/theme/app_theme.dart';
import 'package:fintech_wallet/core/models/models.dart';
import 'package:fintech_wallet/core/providers/providers.dart';
import 'package:fintech_wallet/features/dashboard/widgets/section_header.dart';

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weeklyData = ref.watch(weeklySpendingProvider);
    final categorySpending = ref.watch(categorySpendingProvider);
    final totalSpending =
        categorySpending.values.fold(0.0, (sum, v) => sum + v);

    return SafeArea(
      bottom: false,
      child: AnimationLimiter(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // ── Header ──
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: Row(
                  children: [
                    const Icon(Iconsax.chart_215, color: AppColors.primary, size: 28),
                    const SizedBox(width: 12),
                    Text('Analytics', style: AppTypography.headlineLarge),
                    const Spacer(),
                    GlassContainer(
                      borderRadius: 12,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      blur: 10,
                      child: Row(
                        children: [
                          const Icon(Iconsax.calendar_1, size: 16, color: AppColors.textSecondary),
                          const SizedBox(width: 6),
                          Text('This Week', style: AppTypography.bodySmall.copyWith(fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Summary Cards ──
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: AnimationConfiguration.staggeredList(
                  position: 0,
                  duration: const Duration(milliseconds: 500),
                  child: SlideAnimation(
                    verticalOffset: 50,
                    child: FadeInAnimation(
                      child: Row(
                        children: [
                          Expanded(
                            child: _SummaryCard(
                              title: 'Income',
                              amount: '\$9,700.00',
                              icon: Iconsax.arrow_down,
                              iconColor: AppColors.income,
                              trend: '+12.5%',
                              trendUp: true,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _SummaryCard(
                              title: 'Expense',
                              amount: '\$2,391.71',
                              icon: Iconsax.arrow_up_3,
                              iconColor: AppColors.expense,
                              trend: '-8.3%',
                              trendUp: false,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // ── Spending Chart ──
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: AnimationConfiguration.staggeredList(
                  position: 1,
                  duration: const Duration(milliseconds: 500),
                  child: SlideAnimation(
                    verticalOffset: 50,
                    child: FadeInAnimation(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SectionHeader(title: 'Weekly Spending'),
                          const SizedBox(height: 24),
                          _SpendingChart(data: weeklyData),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // ── Category Breakdown ──
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
                child: AnimationConfiguration.staggeredList(
                  position: 2,
                  duration: const Duration(milliseconds: 500),
                  child: SlideAnimation(
                    verticalOffset: 50,
                    child: FadeInAnimation(
                      child: const SectionHeader(title: 'Spending by Category'),
                    ),
                  ),
                ),
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 100),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final entry = categorySpending.entries.elementAt(index);
                    final percent = (entry.value / totalSpending * 100);
                    // Create a temporary Transaction just to get icon/color
                    final tempTx = Transaction(
                      id: '',
                      title: '',
                      subtitle: '',
                      amount: 0,
                      type: TransactionType.expense,
                      category: entry.key,
                      date: DateTime.now(),
                    );
                    return AnimationConfiguration.staggeredList(
                      position: index + 3,
                      duration: const Duration(milliseconds: 400),
                      child: SlideAnimation(
                        verticalOffset: 40,
                        child: FadeInAnimation(
                          child: _CategoryTile(
                            icon: tempTx.categoryIcon,
                            color: tempTx.categoryColor,
                            label: _categoryLabel(entry.key),
                            amount: entry.value,
                            percent: percent,
                          ),
                        ),
                      ),
                    );
                  },
                  childCount: categorySpending.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _categoryLabel(TransactionCategory cat) {
    switch (cat) {
      case TransactionCategory.food:
        return 'Food & Drinks';
      case TransactionCategory.subscription:
        return 'Subscriptions';
      case TransactionCategory.transfer:
        return 'Transfers';
      case TransactionCategory.shopping:
        return 'Shopping';
      case TransactionCategory.transport:
        return 'Transport';
      case TransactionCategory.entertainment:
        return 'Entertainment';
      default:
        return 'Other';
    }
  }
}

// ──────────────────────────────────────────────
// Summary Card Widget
// ──────────────────────────────────────────────
class _SummaryCard extends StatelessWidget {
  final String title;
  final String amount;
  final IconData icon;
  final Color iconColor;
  final String trend;
  final bool trendUp;

  const _SummaryCard({
    required this.title,
    required this.amount,
    required this.icon,
    required this.iconColor,
    required this.trend,
    required this.trendUp,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadii.lg),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.surfaceDark.withAlpha(200),
            borderRadius: BorderRadius.circular(AppRadii.lg),
            border: Border.all(color: AppColors.glassBorder.withAlpha(20)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: iconColor.withAlpha(25),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Icon(icon, color: iconColor, size: 18),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: (trendUp ? AppColors.income : AppColors.expense).withAlpha(20),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      trend,
                      style: AppTypography.labelSmall.copyWith(
                        color: trendUp ? AppColors.income : AppColors.expense,
                        fontWeight: FontWeight.w600,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(title, style: AppTypography.bodySmall),
              const SizedBox(height: 4),
              Text(
                amount,
                style: AppTypography.headlineMedium.copyWith(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// Spending Chart Widget
// ──────────────────────────────────────────────
class _SpendingChart extends StatelessWidget {
  final List<SpendingData> data;

  const _SpendingChart({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      padding: const EdgeInsets.fromLTRB(8, 20, 20, 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark.withAlpha(180),
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: AppColors.glassBorder.withAlpha(20)),
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 150,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: AppColors.glassBorder.withAlpha(15),
                strokeWidth: 1,
                dashArray: [5, 5],
              );
            },
          ),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                interval: 150,
                getTitlesWidget: (value, meta) {
                  return Text(
                    '\$${value.toInt()}',
                    style: AppTypography.labelSmall.copyWith(fontSize: 9),
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index >= 0 && index < data.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        data[index].day,
                        style: AppTypography.labelSmall.copyWith(fontSize: 10),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: data.length - 1.0,
          minY: 0,
          maxY: 600,
          lineBarsData: [
            LineChartBarData(
              spots: List.generate(
                data.length,
                (i) => FlSpot(i.toDouble(), data[i].amount),
              ),
              isCurved: true,
              curveSmoothness: 0.35,
              color: AppColors.primary,
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, bar, index) {
                  return FlDotCirclePainter(
                    radius: 4,
                    color: AppColors.primary,
                    strokeWidth: 2,
                    strokeColor: AppColors.scaffoldBg,
                  );
                },
              ),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.primary.withAlpha(60),
                    AppColors.primary.withAlpha(5),
                  ],
                ),
              ),
            ),
          ],
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              getTooltipColor: (touchedSpot) => AppColors.surfaceLight,
              tooltipRoundedRadius: 12,
              getTooltipItems: (touchedSpots) {
                return touchedSpots.map((spot) {
                  return LineTooltipItem(
                    '\$${spot.y.toInt()}',
                    AppTypography.labelLarge.copyWith(
                      color: AppColors.primary,
                      fontSize: 13,
                    ),
                  );
                }).toList();
              },
            ),
          ),
        ),
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeOutCubic,
      ),
    );
  }
}

// ──────────────────────────────────────────────
// Category Tile Widget
// ──────────────────────────────────────────────
class _CategoryTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final double amount;
  final double percent;

  const _CategoryTile({
    required this.icon,
    required this.color,
    required this.label,
    required this.amount,
    required this.percent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark.withAlpha(180),
        borderRadius: BorderRadius.circular(AppRadii.md),
        border: Border.all(color: AppColors.glassBorder.withAlpha(20)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withAlpha(25),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: Icon(icon, color: color, size: 20)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTypography.titleMedium.copyWith(fontSize: 14)),
                const SizedBox(height: 6),
                // ── Progress bar ──
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: SizedBox(
                    height: 5,
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: percent / 100),
                      duration: const Duration(milliseconds: 1000),
                      curve: Curves.easeOutCubic,
                      builder: (context, value, child) {
                        return LinearProgressIndicator(
                          value: value,
                          backgroundColor: color.withAlpha(20),
                          valueColor: AlwaysStoppedAnimation(color),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${amount.toStringAsFixed(2)}',
                style: AppTypography.titleMedium.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${percent.toStringAsFixed(1)}%',
                style: AppTypography.labelSmall.copyWith(fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
