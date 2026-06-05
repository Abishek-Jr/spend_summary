import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/spend_controller.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

class AddTransactionSheet extends GetView<SpendController> {
  const AddTransactionSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      padding: EdgeInsets.only(bottom: bottomPad),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
        border: const Border(
          top:   BorderSide(color: AppColors.border),
          left:  BorderSide(color: AppColors.border),
          right: BorderSide(color: AppColors.border),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(22.w, 8.h, 22.w, 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 40.w, height: 4.h,
                  margin: EdgeInsets.only(bottom: 20.h),
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('Add Transaction', style: GoogleFonts.spaceGrotesk(
                    color: AppColors.textHigh, fontSize: 20.sp, fontWeight: FontWeight.w800)),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    width: 34.w, height: 34.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.surfaceHi,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Icon(Icons.close_rounded, color: AppColors.textMid, size: 18.sp),
                  ),
                ),
              ]),
              SizedBox(height: 22.h),
              Obx(() => _TypeToggle(
                isCredit: controller.isCredit.value,
                onChanged: controller.toggleCredit,
              )),
              SizedBox(height: 18.h),
              _SheetField(
                controller: controller.amountController,
                hint: '0.00',
                label: 'Amount',
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                prefix: Text('₹  ', style: GoogleFonts.spaceGrotesk(
                    color: AppColors.primary, fontSize: 16.sp, fontWeight: FontWeight.w700)),
              ),
              SizedBox(height: 14.h),
              _SheetField(
                controller: controller.titleController,
                hint: 'e.g. Swiggy',
                label: 'Title',
              ),
              SizedBox(height: 18.h),
              Text('Category', style: GoogleFonts.plusJakartaSans(
                  color: AppColors.textMid, fontSize: 12.sp, fontWeight: FontWeight.w600)),
              SizedBox(height: 10.h),
              SizedBox(
                height: 46.h,
                child: Obx(() => ListView(
                  scrollDirection: Axis.horizontal,
                  children: MockData.categories.map((cat) {
                    final sel = controller.addCategory.value == cat.category;
                    return GestureDetector(
                      onTap: () => controller.setAddCategory(cat.category),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: EdgeInsets.only(right: 8.w),
                        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22.r),
                          color: sel ? cat.color.withOpacity(.15) : AppColors.surfaceHi,
                          border: Border.all(
                            color: sel ? cat.color : AppColors.border,
                          ),
                        ),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          Icon(cat.icon,
                              color: sel ? cat.color : AppColors.textMid, size: 14.sp),
                          SizedBox(width: 6.w),
                          Text(cat.label, style: GoogleFonts.plusJakartaSans(
                            color: sel ? cat.color : AppColors.textMid,
                            fontSize: 12.sp,
                            fontWeight: sel ? FontWeight.w700 : FontWeight.w400,
                          )),
                        ]),
                      ),
                    );
                  }).toList(),
                )),
              ),
              SizedBox(height: 26.h),
              SizedBox(
                width: double.infinity,
                child: _GradientButton(
                  label: 'Save Transaction',
                  onTap: controller.submitTransaction,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TypeToggle extends StatelessWidget {
  final bool                isCredit;
  final ValueChanged<bool>  onChanged;
  const _TypeToggle({required this.isCredit, required this.onChanged});

  @override
  Widget build(BuildContext context) => Row(children: [
    _Pill(label: 'Expense', icon: Icons.arrow_upward_rounded,
        color: AppColors.negative, selected: !isCredit, onTap: () => onChanged(false)),
    SizedBox(width: 10.w),
    _Pill(label: 'Income',  icon: Icons.arrow_downward_rounded,
        color: AppColors.positive, selected: isCredit,  onTap: () => onChanged(true)),
  ]);
}

class _Pill extends StatelessWidget {
  final String       label;
  final IconData     icon;
  final Color        color;
  final bool         selected;
  final VoidCallback onTap;
  const _Pill({required this.label, required this.icon, required this.color,
    required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14.r),
        color: selected ? color.withOpacity(.13) : AppColors.surfaceHi,
        border: Border.all(color: selected ? color : AppColors.border),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: selected ? color : AppColors.textMid, size: 14.sp),
        SizedBox(width: 6.w),
        Text(label, style: GoogleFonts.plusJakartaSans(
            color: selected ? color : AppColors.textMid, fontSize: 13.sp,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w400)),
      ]),
    ),
  );
}

class _SheetField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String label;
  final TextInputType? keyboardType;
  final Widget? prefix;
  const _SheetField({required this.controller, required this.hint,
    required this.label, this.keyboardType, this.prefix});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: GoogleFonts.plusJakartaSans(
          color: AppColors.textMid, fontSize: 12.sp, fontWeight: FontWeight.w600)),
      SizedBox(height: 8.h),
      Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceHi,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColors.border),
        ),
        child: TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: GoogleFonts.plusJakartaSans(color: AppColors.textHigh, fontSize: 14.sp),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.plusJakartaSans(
                color: AppColors.textLow, fontSize: 14.sp),
            prefixIcon: prefix != null
                ? Padding(padding: EdgeInsets.only(left: 16.w, top: 14.h),
                child: prefix)
                : null,
            prefixIconConstraints: const BoxConstraints(),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w, vertical: 14.h),
          ),
        ),
      ),
    ],
  );
}

class _GradientButton extends StatelessWidget {
  final String       label;
  final VoidCallback onTap;
  const _GradientButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.secondary],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: const [
          BoxShadow(color: AppColors.primaryGlow, blurRadius: 20, offset: Offset(0, 8)),
        ],
      ),
      child: Center(
        child: Text(label, style: GoogleFonts.spaceGrotesk(
            color: AppColors.bg, fontSize: 15.sp, fontWeight: FontWeight.w800,
            letterSpacing: .3)),
      ),
    ),
  );
}