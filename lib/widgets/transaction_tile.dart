import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

class TransactionTile extends StatelessWidget {
  final Transaction tx;
  final int         index;

  const TransactionTile({super.key, required this.tx, required this.index});

  @override
  Widget build(BuildContext context) {
    final summary  = MockData.summaryFor(tx.category);
    final color    = summary.color;
    final amtColor = tx.isCredit ? AppColors.positive : AppColors.textHigh;

    return RepaintBoundary(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 3.5.h),
        decoration: BoxDecoration(
          color: AppColors.surfaceHi,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: AppColors.border),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(18.r),
            onTap: () {},
            splashColor: color.withOpacity(.06),
            highlightColor: color.withOpacity(.03),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.h),
              child: Row(children: [
                Container(
                  width: 46.w, height: 46.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [color.withOpacity(.2), color.withOpacity(.06)],
                    ),
                    border: Border.all(color: color.withOpacity(.3)),
                  ),
                  child: Icon(summary.icon, color: color, size: 20.sp),
                ),
                SizedBox(width: 13.w),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(tx.title,
                        style: GoogleFonts.plusJakartaSans(
                            color: AppColors.textHigh, fontSize: 13.sp, fontWeight: FontWeight.w700),
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    SizedBox(height: 2.h),
                    Text(tx.subtitle,
                        style: GoogleFonts.plusJakartaSans(
                            color: AppColors.textMid, fontSize: 11.sp),
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    SizedBox(height: 4.h),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 2.h),
                      decoration: BoxDecoration(
                        color: color.withOpacity(.1),
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(summary.label,
                          style: GoogleFonts.plusJakartaSans(
                              color: color, fontSize: 9.sp, fontWeight: FontWeight.w600)),
                    ),
                  ]),
                ),
                SizedBox(width: 10.w),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text(tx.formattedAmount,
                      style: GoogleFonts.spaceGrotesk(
                          color: amtColor, fontSize: 13.sp, fontWeight: FontWeight.w800),
                      overflow: TextOverflow.ellipsis),
                  SizedBox(height: 3.h),
                  Text(DateFormat('MMM d').format(tx.date),
                      style: GoogleFonts.plusJakartaSans(
                          color: AppColors.textLow, fontSize: 11.sp)),
                ]),
              ]),
            ),
          ),
        ),
      )
          .animate(delay: Duration(milliseconds: 25 * (index % 25)))
          .fadeIn(duration: 350.ms)
          .slideY(begin: .06, end: 0),
    );
  }
}

class DateGroupHeader extends StatelessWidget {
  final String label;
  const DateGroupHeader({super.key, required this.label});

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 4.h),
    child: Row(children: [
      Text(label,
          style: GoogleFonts.spaceGrotesk(
              color: AppColors.textLow, fontSize: 10.sp,
              fontWeight: FontWeight.w700, letterSpacing: .8)),
      SizedBox(width: 10.w),
      Expanded(child: Container(height: 1, color: AppColors.border)),
    ]),
  );
}