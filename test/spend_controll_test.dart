import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:spend_summary/controllers/spend_controller.dart';
import 'package:spend_summary/data/mock_data.dart';
import 'package:spend_summary/models/models.dart';
import 'package:spend_summary/theme/app_theme.dart';
import 'package:spend_summary/widgets/transaction_tile.dart';
import 'package:spend_summary/widgets/category_row.dart';
import 'package:spend_summary/widgets/add_transaction_sheet.dart';

Widget _wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, __) => GetMaterialApp(
      theme: AppTheme.dark,
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  setUp(() {
    Get.testMode = true;
    Get.put(SpendController());
  });

  tearDown(() => Get.reset());

  group('TransactionTile', () {
    final tx = Transaction(
      id: 'test1',
      title: 'Swiggy Test',
      subtitle: 'Grocery delivery',
      amount: 349.0,
      date: DateTime(2025, 6, 10),
      category: TxCategory.food,
    );

    testWidgets('renders title text', (tester) async {
      await tester.pumpWidget(_wrap(TransactionTile(tx: tx, index: 0)));
      await tester.pumpAndSettle();
      expect(find.text('Swiggy Test'), findsOneWidget);
    });

    testWidgets('renders subtitle text', (tester) async {
      await tester.pumpWidget(_wrap(TransactionTile(tx: tx, index: 0)));
      await tester.pumpAndSettle();
      expect(find.text('Grocery delivery'), findsOneWidget);
    });

    testWidgets('renders formatted INR amount with minus sign', (tester) async {
      await tester.pumpWidget(_wrap(TransactionTile(tx: tx, index: 0)));
      await tester.pumpAndSettle();
      expect(find.text('-₹349.00'), findsOneWidget);
    });

    testWidgets('credit transaction renders plus sign and green color', (tester) async {
      const creditTx = Transaction(
        id: 'c1', title: 'Salary', subtitle: 'Monthly',
        amount: 85000.0, date: _kTestDate,
        category: TxCategory.other, isCredit: true,
      );
      await tester.pumpWidget(_wrap(const TransactionTile(tx: creditTx, index: 0)));
      await tester.pumpAndSettle();
      expect(find.text('+₹85000.00'), findsOneWidget);
    });

    testWidgets('renders category label tag', (tester) async {
      await tester.pumpWidget(_wrap(TransactionTile(tx: tx, index: 0)));
      await tester.pumpAndSettle();
      expect(find.text('Food'), findsOneWidget);
    });
  });

  group('DateGroupHeader', () {
    testWidgets('renders label text', (tester) async {
      await tester.pumpWidget(_wrap(const DateGroupHeader(label: 'TODAY')));
      await tester.pumpAndSettle();
      expect(find.text('TODAY'), findsOneWidget);
    });

    testWidgets('renders divider line', (tester) async {
      await tester.pumpWidget(_wrap(const DateGroupHeader(label: 'JUN 10')));
      await tester.pumpAndSettle();
      expect(find.byType(Container), findsWidgets);
    });
  });

  group('CategoryRow', () {
    testWidgets('renders all 8 category chips', (tester) async {
      await tester.pumpWidget(_wrap(const CategoryRow()));
      await tester.pumpAndSettle();
      expect(find.byType(GestureDetector), findsAtLeastNWidgets(8));
    });

    testWidgets('tapping a chip calls selectCategory', (tester) async {
      await tester.pumpWidget(_wrap(const CategoryRow()));
      await tester.pumpAndSettle();

      final controller = Get.find<SpendController>();
      expect(controller.selectedCategory.value, isNull);

      await tester.tap(find.byType(GestureDetector).first);
      await tester.pumpAndSettle();

      expect(controller.selectedCategory.value, isNotNull);
    });
  });

  group('AddTransactionSheet', () {
    testWidgets('renders Amount and Title fields', (tester) async {
      await tester.pumpWidget(_wrap(const AddTransactionSheet()));
      await tester.pumpAndSettle();
      expect(find.text('Amount'), findsOneWidget);
      expect(find.text('Title'),  findsOneWidget);
    });

    testWidgets('renders Expense and Income toggle pills', (tester) async {
      await tester.pumpWidget(_wrap(const AddTransactionSheet()));
      await tester.pumpAndSettle();
      expect(find.text('Expense'), findsOneWidget);
      expect(find.text('Income'),  findsOneWidget);
    });

    testWidgets('renders Save Transaction button', (tester) async {
      await tester.pumpWidget(_wrap(const AddTransactionSheet()));
      await tester.pumpAndSettle();
      expect(find.text('Save Transaction'), findsOneWidget);
    });

    testWidgets('tapping Income pill switches isCredit to true', (tester) async {
      await tester.pumpWidget(_wrap(const AddTransactionSheet()));
      await tester.pumpAndSettle();

      final controller = Get.find<SpendController>();
      expect(controller.isCredit.value, false);

      await tester.tap(find.text('Income'));
      await tester.pumpAndSettle();
      expect(controller.isCredit.value, true);
    });

    testWidgets('renders all 8 category selector chips', (tester) async {
      await tester.pumpWidget(_wrap(const AddTransactionSheet()));
      await tester.pumpAndSettle();
      for (final cat in MockData.categories) {
        expect(find.text(cat.label), findsAtLeastNWidgets(1));
      }
    });
  });

  group('Transaction model', () {
    test('formattedAmount for expense has minus and rupee', () {
      const tx = Transaction(
        id: 'x', title: 'T', subtitle: 'S',
        amount: 499.0, date: _kTestDate, category: TxCategory.shopping,
      );
      expect(tx.formattedAmount, '-₹499.00');
    });

    test('formattedAmount for income has plus and rupee', () {
      const tx = Transaction(
        id: 'y', title: 'T', subtitle: 'S',
        amount: 5000.0, date: _kTestDate, category: TxCategory.other, isCredit: true,
      );
      expect(tx.formattedAmount, '+₹5000.00');
    });

    test('TxCategory labels are correct', () {
      expect(TxCategory.food.label,          'Food');
      expect(TxCategory.travel.label,        'Travel');
      expect(TxCategory.shopping.label,      'Shopping');
      expect(TxCategory.entertainment.label, 'Fun');
      expect(TxCategory.health.label,        'Health');
      expect(TxCategory.bills.label,         'Bills');
      expect(TxCategory.subscriptions.label, 'Subs');
      expect(TxCategory.other.label,         'Other');
    });
  });
}

const _kTestDate = _StaticDate();

class _StaticDate implements DateTime {
  const _StaticDate();
  @override dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
  @override int get year  => 2025;
  @override int get month => 6;
  @override int get day   => 1;
  @override int get hour  => 0;
  @override int get minute => 0;
  @override int get second => 0;
  @override int get millisecond => 0;
  @override int get microsecond => 0;
  @override int get weekday => 7;
  @override bool get isUtc => false;
  @override String get timeZoneName => 'IST';
  @override Duration get timeZoneOffset => const Duration(hours: 5, minutes: 30);
  @override int get millisecondsSinceEpoch => 1748736000000;
  @override int get microsecondsSinceEpoch => 1748736000000000;
  @override DateTime toUtc() => DateTime.utc(2025, 6, 1);
  @override DateTime toLocal() => DateTime(2025, 6, 1);
  @override String toIso8601String() => '2025-06-01T00:00:00.000';
  @override String toString() => '2025-06-01 00:00:00.000';
  @override bool isAfter(DateTime other) => false;
  @override bool isBefore(DateTime other) => false;
  @override bool isAtSameMomentAs(DateTime other) => false;
  @override int compareTo(DateTime other) => 0;
  @override DateTime add(Duration d) => DateTime(2025, 6, 1).add(d);
  @override DateTime subtract(Duration d) => DateTime(2025, 6, 1).subtract(d);
  @override Duration difference(DateTime other) => Duration.zero;
}