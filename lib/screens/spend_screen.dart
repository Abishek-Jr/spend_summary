import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import '../controllers/spend_controller.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/header_card.dart';
import '../widgets/category_row.dart';
import '../widgets/transaction_tile.dart';
import '../widgets/add_transaction_sheet.dart';

class SpendScreen extends GetView<SpendController> {
  const SpendScreen({super.key});

  static const _navItems = [
    NavItem(icon: Iconsax.home_2,    label: 'Home'),
    NavItem(icon: Iconsax.chart_2,   label: 'Analytics'),
    NavItem(icon: Iconsax.wallet_2,  label: 'Wallet'),
    NavItem(icon: Iconsax.setting_2, label: 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.statusBar,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        extendBody: true,
        body: CustomScrollView(
          controller: controller.scrollController,
          physics: const BouncingScrollPhysics(),
          slivers: [
            _buildAppBar(),
            _buildHeaderCard(),
            _buildSummaryStats(),
            _buildCategorySection(),
            _buildTransactionSection(),
            _buildTransactionList(),
            SliverToBoxAdapter(child: SizedBox(height: 130.h)),
          ],
        ),
        floatingActionButton: _buildFAB(),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        bottomNavigationBar: _buildBottomNav(),
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      backgroundColor: AppColors.bg,
      surfaceTintColor: Colors.transparent,
      pinned: true,
      collapsedHeight: 62.h,
      expandedHeight: 62.h,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(color: AppColors.bg),
        title: Obx(() => AnimatedOpacity(
          opacity: controller.showStickyAmount.value ? 1 : 0,
          duration: const Duration(milliseconds: 200),
          child: Obx(() {
            final spend = controller.currentSpend;
            final formatted = '₹${spend.toStringAsFixed(0).replaceAllMapped(
              RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                  (m) => '${m[1]},',
            )}';
            return Text(formatted, style: GoogleFonts.spaceGrotesk(
                color: AppColors.textHigh, fontSize: 17.sp, fontWeight: FontWeight.w800));
          }),
        )),
        centerTitle: true,
      ),
      leading: Padding(
        padding: EdgeInsets.only(left: 16.w, top: 6.h, bottom: 6.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Good morning 👋', style: GoogleFonts.plusJakartaSans(
                color: AppColors.textLow, fontSize: 10.sp)),
            Text(controller.userName, style: GoogleFonts.spaceGrotesk(
                color: AppColors.textHigh, fontSize: 15.sp, fontWeight: FontWeight.w800)),
          ],
        ),
      ),
      leadingWidth: 160.w,
      actions: [
        _AppBarIcon(icon: Iconsax.search_normal),
        _NotifIcon(),
        Padding(
          padding: EdgeInsets.only(right: 16.w, top: 8.h, bottom: 8.h),
          child: Container(
            width: 34.w, height: 34.w,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary]),
            ),
            child: Center(
              child: Text(controller.userName[0], style: GoogleFonts.spaceGrotesk(
                  color: AppColors.bg, fontSize: 14.sp, fontWeight: FontWeight.w800)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderCard() => const SliverToBoxAdapter(child: SpendHeaderCard());

  Widget _buildSummaryStats() => SliverToBoxAdapter(
    child: Padding(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
      child: Obx(() => Row(children: [
        _QuickStat(label: 'Transactions', value: '${controller.txCount}',
            icon: Iconsax.receipt_item, color: AppColors.primary),
        SizedBox(width: 10.w),
        _QuickStat(label: 'Categories', value: '8',
            icon: Iconsax.category, color: AppColors.secondary),
        SizedBox(width: 10.w),
        _QuickStat(label: 'Avg / day', value: '₹${(controller.currentSpend / 30).toStringAsFixed(0)}',
            icon: Iconsax.chart, color: AppColors.accent),
      ]))
          .animate().fadeIn(duration: 400.ms, delay: 300.ms)
          .slideY(begin: .08, end: 0),
    ),
  );

  Widget _buildCategorySection() => SliverToBoxAdapter(
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _SectionHeader(
        title: 'Spend by Category',
        trailing: Obx(() => controller.selectedCategory.value != null
            ? GestureDetector(
          onTap: () => controller.selectCategory(null),
          child: Text('Clear filter', style: GoogleFonts.plusJakartaSans(
              color: AppColors.primary, fontSize: 12.sp, fontWeight: FontWeight.w600)),
        )
            : const SizedBox()),
      ),
      const CategoryRow(),
    ]),
  );

  Widget _buildTransactionSection() => SliverToBoxAdapter(
    child: Obx(() {
      final cat   = controller.selectedCategory.value;
      final count = controller.filteredTxns.length;
      return _SectionHeader(
        title: cat == null
            ? 'Recent Transactions'
            : '${cat.label} — $count transactions',
        trailing: const SizedBox(),
      );
    }),
  );

  Widget _buildTransactionList() {
    return Obx(() {
      final items = controller.buildGrouped();
      if (items.isEmpty) return SliverToBoxAdapter(child: _EmptyState());
      return SliverList(
        delegate: SliverChildBuilderDelegate(
              (_, i) {
            final item = items[i];
            if (item is String) return DateGroupHeader(label: item);
            final tx    = item as Transaction;
            final txIdx = items.sublist(0, i).whereType<Transaction>().length;
            return TransactionTile(tx: tx, index: txIdx);
          },
          childCount: items.length,
        ),
      );
    });
  }

  Widget _buildFAB() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18.r),
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.secondary],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
        boxShadow: const [
          BoxShadow(color: AppColors.primaryGlow, blurRadius: 24, offset: Offset(0, 10)),
        ],
      ),
      child: FloatingActionButton.extended(
        onPressed: () => Get.bottomSheet(
          const AddTransactionSheet(),
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        icon: Icon(Iconsax.add, color: AppColors.bg, size: 20.sp),
        label: Text('Add', style: GoogleFonts.spaceGrotesk(
            color: AppColors.bg, fontWeight: FontWeight.w800, fontSize: 14.sp)),
      ),
    )
        .animate()
        .scale(delay: 700.ms, duration: 450.ms, curve: Curves.elasticOut);
  }

  Widget _buildBottomNav() {
    return ClipRect(
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 6.h),
            child: Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(_navItems.length, (i) {
                final item = _navItems[i];
                final sel  = controller.navIndex.value == i;
                return GestureDetector(
                  onTap: () => controller.setNav(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14.r),
                      gradient: sel
                          ? const LinearGradient(
                          colors: [AppColors.primaryGlow, AppColors.secondaryGlow])
                          : null,
                    ),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Icon(item.icon,
                          color: sel ? AppColors.primary : AppColors.textLow, size: 22.sp),
                      SizedBox(height: 3.h),
                      Text(item.label, style: GoogleFonts.plusJakartaSans(
                        color: sel ? AppColors.primary : AppColors.textLow,
                        fontSize: 10.sp,
                        fontWeight: sel ? FontWeight.w700 : FontWeight.w400,
                      )),
                    ]),
                  ),
                );
              }),
            )),
          ),
        ),
      ),
    );
  }
}

class _AppBarIcon extends StatelessWidget {
  final IconData icon;
  const _AppBarIcon({required this.icon});

  @override
  Widget build(BuildContext context) => Container(
    width: 34.w, height: 34.w,
    margin: EdgeInsets.only(top: 8.h, right: 4.w),
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: AppColors.surfaceHi,
      border: Border.all(color: AppColors.border),
    ),
    child: Icon(icon, color: AppColors.textMid, size: 17.sp),
  );
}

class _NotifIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Stack(
    children: [
      _AppBarIcon(icon: Iconsax.notification),
      Positioned(
        top: 8, right: 4,
        child: Container(
          width: 8.w, height: 8.w,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.accent,
          ),
        ),
      ),
    ],
  );
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final Widget trailing;
  const _SectionHeader({required this.title, required this.trailing});

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(16.w, 22.h, 16.w, 12.h),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(title, style: GoogleFonts.spaceGrotesk(
              color: AppColors.textHigh, fontSize: 15.sp, fontWeight: FontWeight.w800),
              overflow: TextOverflow.ellipsis),
        ),
        trailing,
      ],
    ),
  );
}

class _QuickStat extends StatelessWidget {
  final String   label;
  final String   value;
  final IconData icon;
  final Color    color;
  const _QuickStat({required this.label, required this.value,
    required this.icon, required this.color});

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 10.w),
      decoration: BoxDecoration(
        color: color.withOpacity(.08),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: color.withOpacity(.2)),
      ),
      child: Row(children: [
        Icon(icon, color: color, size: 16.sp),
        SizedBox(width: 6.w),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(value,
                style: GoogleFonts.spaceGrotesk(
                    color: AppColors.textHigh, fontSize: 13.sp, fontWeight: FontWeight.w800),
                overflow: TextOverflow.ellipsis),
            Text(label, style: GoogleFonts.plusJakartaSans(
                color: AppColors.textMid, fontSize: 8.sp)),
          ]),
        ),
      ]),
    ),
  );
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(vertical: 60.h),
    child: Column(children: [
      Icon(Iconsax.document_text, color: AppColors.textLow, size: 52.sp),
      SizedBox(height: 12.h),
      Text('No transactions found', style: GoogleFonts.plusJakartaSans(
          color: AppColors.textMid, fontSize: 14.sp)),
      SizedBox(height: 4.h),
      Text('Try clearing the category filter', style: GoogleFonts.plusJakartaSans(
          color: AppColors.textLow, fontSize: 12.sp)),
    ]),
  );
}