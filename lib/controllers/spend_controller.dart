import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../data/mock_data.dart';
import '../models/models.dart';

class SpendController extends GetxController {
  final selectedCategory  = Rxn<TxCategory>();
  final filteredTxns      = <Transaction>[].obs;
  final navIndex          = 0.obs;
  final showStickyAmount  = false.obs;
  final isCredit          = false.obs;
  final addCategory       = TxCategory.food.obs;
  final amountController  = TextEditingController();
  final titleController   = TextEditingController();
  final categories        = MockData.categories;
  final weeklySpend       = MockData.weeklySpend;
  final weekDays          = MockData.weekDays;
  final _allTxns          = <Transaction>[...MockData.transactions].obs;
  final scrollController  = ScrollController();

  double get currentSpend   => _allTxns.where((t) => !t.isCredit).fold(0.0, (s, t) => s + t.amount);
  double get lastMonthSpend => MockData.lastMonthSpend;
  double get budget         => MockData.budget;
  double get pctChange      => ((currentSpend - lastMonthSpend) / lastMonthSpend) * 100;
  double get budgetPct      => (currentSpend / budget).clamp(0.0, 1.0);
  double get remaining      => budget - currentSpend;
  String get userName       => MockData.userName;
  String get monthLabel     => MockData.monthLabel;
  int    get txCount        => _allTxns.length;

  CategorySummary get topCategory =>
      categories.reduce((a, b) => a.total > b.total ? a : b);

  double get totalCredit => _allTxns
      .where((t) => t.isCredit)
      .fold(0.0, (sum, t) => sum + t.amount);

  @override
  void onInit() {
    super.onInit();
    filteredTxns.assignAll(_allTxns);
    scrollController.addListener(_onScroll);
  }

  @override
  void onClose() {
    scrollController
      ..removeListener(_onScroll)
      ..dispose();
    amountController.dispose();
    titleController.dispose();
    super.onClose();
  }

  void _onScroll() {
    final over = scrollController.offset > 220;
    if (over != showStickyAmount.value) showStickyAmount.value = over;
  }

  void selectCategory(TxCategory? cat) {
    if (selectedCategory.value == cat) {
      selectedCategory.value = null;
      filteredTxns.assignAll(_allTxns);
    } else {
      selectedCategory.value = cat;
      filteredTxns.assignAll(
        cat == null ? _allTxns : _allTxns.where((t) => t.category == cat),
      );
    }
  }

  bool isSelected(TxCategory cat) => selectedCategory.value == cat;
  void setNav(int i) => navIndex.value = i;
  void toggleCredit(bool v) => isCredit.value = v;
  void setAddCategory(TxCategory cat) => addCategory.value = cat;

  void submitTransaction() {
    final amountText = amountController.text.trim();
    final titleText  = titleController.text.trim();

    if (amountText.isEmpty || titleText.isEmpty) {
      Get.snackbar(
        'Missing fields',
        'Please enter both amount and title.',
        backgroundColor: const Color(0xFF1A1530),
        colorText: const Color(0xFFFF4D6D),
        borderRadius: 14,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      );
      return;
    }

    final amount = double.tryParse(amountText);
    if (amount == null || amount <= 0) {
      Get.snackbar(
        'Invalid amount',
        'Please enter a valid positive amount.',
        backgroundColor: const Color(0xFF1A1530),
        colorText: const Color(0xFFFF4D6D),
        borderRadius: 14,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      );
      return;
    }

    final newTx = Transaction(
      id:       'tx_${DateTime.now().millisecondsSinceEpoch}',
      title:    titleText,
      subtitle: isCredit.value ? 'Income received' : 'Manual entry',
      amount:   amount,
      date:     DateTime.now(),
      category: addCategory.value,
      isCredit: isCredit.value,
    );

    _allTxns.insert(0, newTx);

    final cat = selectedCategory.value;
    if (cat == null) {
      filteredTxns.assignAll(_allTxns);
    } else if (cat == newTx.category) {
      filteredTxns.assignAll(_allTxns.where((t) => t.category == cat));
    }

    amountController.clear();
    titleController.clear();
    isCredit.value    = false;
    addCategory.value = TxCategory.food;

    Get.back();
    Get.snackbar(
      'Transaction Added',
      '${newTx.formattedAmount} recorded successfully.',
      backgroundColor: const Color(0xFF1A1530),
      colorText: const Color(0xFF00D4FF),
      borderRadius: 14,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    );
  }

  List<Object> buildGrouped() {
    final out  = <Object>[];
    DateTime? prev;
    for (final tx in filteredTxns) {
      final day = DateTime(tx.date.year, tx.date.month, tx.date.day);
      if (prev == null || day != prev) {
        out.add(_dateLabel(tx.date));
        prev = day;
      }
      out.add(tx);
    }
    return out;
  }

  String _dateLabel(DateTime d) {
    final now   = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final d0    = DateTime(d.year, d.month, d.day);
    if (d0 == today) return 'TODAY';
    if (d0 == today.subtract(const Duration(days: 1))) return 'YESTERDAY';
    return DateFormat('MMM d').format(d).toUpperCase();
  }
}

class SpendBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(() => SpendController());
}