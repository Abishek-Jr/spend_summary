import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/spend_controller.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

class CategoryRow extends GetView<SpendController> {
  const CategoryRow({super.key});

  @override
  Widget build(BuildContext context) {
    final cats   = controller.categories;
    final maxAmt = cats.map((c) => c.total).reduce((a, b) => a > b ? a : b);

    return SizedBox(
      height: 115.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: cats.length,
        separatorBuilder: (_, __) => SizedBox(width: 10.w),
        itemBuilder: (_, i) {
          final cat = cats[i];
          return Obx(() {
            final selected = controller.isSelected(cat.category);
            return _CategoryChip(
              summary:  cat,
              selected: selected,
              barPct:   cat.total / maxAmt,
              delay:    Duration(milliseconds: 50 * i),
              onTap:    () => controller.selectCategory(cat.category),
            );
          });
        },
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final CategorySummary summary;
  final bool            selected;
  final double          barPct;
  final Duration        delay;
  final VoidCallback    onTap;

  const _CategoryChip({
    required this.summary,
    required this.selected,
    required this.barPct,
    required this.delay,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = summary.color;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        width: 78.w,
        padding: EdgeInsets.fromLTRB(8.w, 12.h, 8.w, 10.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          color: selected ? color.withOpacity(.16) : AppColors.surfaceHi,
          border: Border.all(
            color: selected ? color : AppColors.border,
            width: selected ? 1.5 : 1,
          ),
          boxShadow: selected
              ? [BoxShadow(color: color.withOpacity(.25), blurRadius: 16, offset: const Offset(0, 6))]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 38.w, height: 38.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withOpacity(.14),
                border: Border.all(color: color.withOpacity(.3), width: .8),
              ),
              child: Icon(summary.icon, color: color, size: 18.sp),
            ),
            Text(summary.label,
              style: GoogleFonts.plusJakartaSans(
                color: selected ? color : AppColors.textMid,
                fontSize: 10.sp,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
              ),
              maxLines: 1, overflow: TextOverflow.ellipsis,
            ),
            Text(summary.formattedTotal,
              style: GoogleFonts.spaceGrotesk(
                color: selected ? color : AppColors.textHigh,
                fontSize: 10.sp,
                fontWeight: FontWeight.w700,
              ),
              maxLines: 1, overflow: TextOverflow.ellipsis,
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(2.r),
              child: Stack(children: [
                Container(height: 3.h, color: AppColors.border),
                FractionallySizedBox(
                  widthFactor: barPct,
                  child: Container(
                    height: 3.h,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ),
              ]),
            ),
          ],
        ),
      )
          .animate(delay: delay)
          .fadeIn(duration: 400.ms)
          .slideX(begin: .12, end: 0),
    );
  }
}