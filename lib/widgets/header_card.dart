import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/spend_controller.dart';
import '../theme/app_theme.dart';

class SpendHeaderCard extends GetView<SpendController> {
  const SpendHeaderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isUp  = controller.pctChange > 0;
      final pctLbl = '${isUp ? "+" : ""}${controller.pctChange.toStringAsFixed(1)}%';
      final spend  = controller.currentSpend;
      final intPart = spend.toInt().toString().replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (m) => '${m[1]},',
      );
      final decPart = (spend - spend.truncate()).toStringAsFixed(2).substring(1);

      return RepaintBoundary(
        child: Container(
          margin: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28.r),
            gradient: const LinearGradient(
              colors: [Color(0xFF16112A), Color(0xFF0C0919)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: AppColors.border),
            boxShadow: const [
              BoxShadow(color: AppColors.primaryGlow, blurRadius: 40, offset: Offset(0, 16)),
              BoxShadow(color: AppColors.secondaryGlow, blurRadius: 60, offset: Offset(-10, 20)),
            ],
          ),
          child: Stack(
            children: [
              Positioned(top: -40, right: -20,
                  child: _GlowCircle(color: AppColors.primary, size: 170.w)),
              Positioned(bottom: -30, left: 30,
                  child: _GlowCircle(color: AppColors.secondary, size: 130.w)),
              Padding(
                padding: EdgeInsets.all(22.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Total Spend', style: GoogleFonts.plusJakartaSans(
                              color: AppColors.textMid, fontSize: 12.sp, letterSpacing: .5)),
                          SizedBox(height: 2.h),
                          Text(controller.monthLabel, style: GoogleFonts.plusJakartaSans(
                              color: AppColors.textLow, fontSize: 11.sp)),
                        ]),
                        _PctBadge(label: pctLbl, isUp: isUp),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Text('₹', style: GoogleFonts.spaceGrotesk(
                          color: AppColors.textMid, fontSize: 22.sp, fontWeight: FontWeight.w600)),
                      SizedBox(width: 2.w),
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                            Text(intPart, style: GoogleFonts.spaceGrotesk(
                                color: AppColors.textHigh, fontSize: 52.sp,
                                fontWeight: FontWeight.w800, height: 1)),
                            Text(decPart, style: GoogleFonts.spaceGrotesk(
                                color: AppColors.textMid, fontSize: 28.sp, fontWeight: FontWeight.w500)),
                          ]),
                        ),
                      ),
                    ])
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 200.ms)
                        .slideY(begin: 0.18, end: 0),
                    SizedBox(height: 4.h),
                    Text('vs ₹${controller.lastMonthSpend.toStringAsFixed(2)} last month',
                        style: GoogleFonts.plusJakartaSans(color: AppColors.textLow, fontSize: 11.sp)),
                    SizedBox(height: 18.h),
                    SizedBox(height: 56.h,
                        child: _SparkLine(data: controller.weeklySpend, days: controller.weekDays)),
                    SizedBox(height: 18.h),
                    Row(children: [
                      _MiniStat(
                        label: 'Income',
                        value: '₹${_compactNum(controller.totalCredit)}',
                        color: AppColors.positive,
                        icon: Icons.arrow_downward_rounded,
                      ),
                      SizedBox(width: 12.w),
                      _MiniStat(
                        label: 'Expense',
                        value: '₹${_compactNum(controller.currentSpend)}',
                        color: AppColors.negative,
                        icon: Icons.arrow_upward_rounded,
                      ),
                      SizedBox(width: 12.w),
                      _MiniStat(
                        label: 'Balance',
                        value: '₹${_compactNum((controller.totalCredit - controller.currentSpend).abs())}',
                        color: AppColors.accent,
                        icon: Icons.account_balance_wallet_rounded,
                      ),
                    ]),
                    SizedBox(height: 18.h),
                    _BudgetBar(
                      pct: controller.budgetPct,
                      remaining: controller.remaining,
                      budget: controller.budget,
                    ),
                  ],
                ),
              ),
            ],
          ),
        )
            .animate()
            .fadeIn(duration: 500.ms)
            .slideY(begin: -0.05, end: 0),
      );
    });
  }

  String _compactNum(double v) {
    if (v >= 100000) return '${(v / 100000).toStringAsFixed(1)}L';
    if (v >= 1000)   return '${(v / 1000).toStringAsFixed(1)}k';
    return v.toStringAsFixed(0);
  }
}

class _GlowCircle extends StatelessWidget {
  final Color  color;
  final double size;
  const _GlowCircle({required this.color, required this.size});

  @override
  Widget build(BuildContext context) => Container(
    width: size, height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: RadialGradient(
        colors: [color.withOpacity(.15), Colors.transparent],
      ),
    ),
  );
}

class _PctBadge extends StatelessWidget {
  final String label;
  final bool   isUp;
  const _PctBadge({required this.label, required this.isUp});

  @override
  Widget build(BuildContext context) {
    final color = isUp ? AppColors.negative : AppColors.positive;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: color.withOpacity(.12),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: color.withOpacity(.35)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(isUp ? Icons.trending_up_rounded : Icons.trending_down_rounded,
            color: color, size: 14.sp),
        SizedBox(width: 4.w),
        Text(label, style: GoogleFonts.spaceGrotesk(
            color: color, fontSize: 12.sp, fontWeight: FontWeight.w700)),
      ]),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String   label;
  final String   value;
  final Color    color;
  final IconData icon;
  const _MiniStat({required this.label, required this.value,
    required this.color, required this.icon});

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: color.withOpacity(.08),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: color.withOpacity(.2)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: color, size: 14.sp),
        SizedBox(height: 4.h),
        Text(value,
            style: GoogleFonts.spaceGrotesk(
                color: AppColors.textHigh, fontSize: 12.sp, fontWeight: FontWeight.w700),
            overflow: TextOverflow.ellipsis, maxLines: 1),
        Text(label, style: GoogleFonts.plusJakartaSans(
            color: AppColors.textMid, fontSize: 9.sp)),
      ]),
    ),
  );
}

class _SparkLine extends StatelessWidget {
  final List<double> data;
  final List<String> days;
  const _SparkLine({required this.data, required this.days});

  @override
  Widget build(BuildContext context) {
    final spots  = [for (var i = 0; i < data.length; i++) FlSpot(i.toDouble(), data[i])];
    final maxY   = data.reduce((a, b) => a > b ? a : b) * 1.25;
    final maxIdx = data.indexOf(data.reduce((a, b) => a > b ? a : b));

    return LineChart(
      LineChartData(
        gridData:   const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        minX: 0, maxX: (data.length - 1).toDouble(),
        minY: 0, maxY: maxY,
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => AppColors.surfaceHi,
            getTooltipItems: (spots) => spots.map((s) => LineTooltipItem(
              '₹${s.y.toInt()}',
              GoogleFonts.spaceGrotesk(color: AppColors.primary, fontSize: 11.sp,
                  fontWeight: FontWeight.w700),
            )).toList(),
          ),
        ),
        titlesData: FlTitlesData(
          show: true,
          leftTitles:   const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles:  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles:    const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (v, _) {
                final i = v.toInt();
                if (i < 0 || i >= days.length) return const SizedBox();
                return Text(days[i], style: GoogleFonts.plusJakartaSans(
                    color: AppColors.textLow, fontSize: 9.sp));
              },
              reservedSize: 18,
            ),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            curveSmoothness: .35,
            color: AppColors.primary,
            barWidth: 2.5,
            dotData: FlDotData(
              show: true,
              checkToShowDot: (spot, _) => spot.x.toInt() == maxIdx,
              getDotPainter: (_, __, ___, ____) => FlDotCirclePainter(
                  radius: 4, color: AppColors.primary,
                  strokeWidth: 2, strokeColor: AppColors.bg),
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [AppColors.primary.withOpacity(.25), Colors.transparent],
                begin: Alignment.topCenter, end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BudgetBar extends StatelessWidget {
  final double pct;
  final double remaining;
  final double budget;
  const _BudgetBar({required this.pct, required this.remaining, required this.budget});

  @override
  Widget build(BuildContext context) {
    final color = pct > .85 ? AppColors.negative : AppColors.primary;
    final remStr = remaining >= 1000
        ? '₹${(remaining / 1000).toStringAsFixed(1)}k'
        : '₹${remaining.toStringAsFixed(0)}';
    final budStr = budget >= 1000
        ? '₹${(budget / 1000).toStringAsFixed(0)}k'
        : '₹${budget.toInt()}';
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text('Budget Progress', style: GoogleFonts.plusJakartaSans(
            color: AppColors.textMid, fontSize: 11.sp)),
        Flexible(
          child: Text('$remStr left of $budStr',
              style: GoogleFonts.spaceGrotesk(
                  color: AppColors.textMid, fontSize: 10.sp, fontWeight: FontWeight.w600),
              overflow: TextOverflow.ellipsis),
        ),
      ]),
      SizedBox(height: 8.h),
      ClipRRect(
        borderRadius: BorderRadius.circular(6.r),
        child: Stack(children: [
          Container(height: 8.h, color: AppColors.border),
          FractionallySizedBox(
            widthFactor: pct,
            child: Container(
              height: 8.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [color, color.withOpacity(.6)]),
              ),
            ),
          ),
        ]),
      ),
      SizedBox(height: 4.h),
      Text('${(pct * 100).toStringAsFixed(0)}% of monthly budget used',
          style: GoogleFonts.plusJakartaSans(color: AppColors.textLow, fontSize: 10.sp)),
    ]);
  }
}