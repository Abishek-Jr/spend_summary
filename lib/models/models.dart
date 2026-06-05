import 'package:flutter/material.dart';

enum TxCategory {
  food,
  travel,
  shopping,
  entertainment,
  health,
  bills,
  subscriptions,
  other;

  String get label => switch (this) {
    food          => 'Food',
    travel        => 'Travel',
    shopping      => 'Shopping',
    entertainment => 'Fun',
    health        => 'Health',
    bills         => 'Bills',
    subscriptions => 'Subs',
    other         => 'Other',
  };
}

class Transaction {
  final String     id;
  final String     title;
  final String     subtitle;
  final double     amount;
  final DateTime   date;
  final TxCategory category;
  final bool       isCredit;

  const Transaction({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.date,
    required this.category,
    this.isCredit = false,
  });

  String get formattedAmount {
    final sign = isCredit ? '+' : '-';
    return '$sign₹${amount.toStringAsFixed(2)}';
  }
}

class CategorySummary {
  final TxCategory category;
  final Color      color;
  final IconData   icon;
  final double     total;
  final int        count;

  const CategorySummary({
    required this.category,
    required this.color,
    required this.icon,
    required this.total,
    required this.count,
  });

  String get label => category.label;

  String get formattedTotal => total >= 1000
      ? '₹${(total / 1000).toStringAsFixed(1)}k'
      : '₹${total.toStringAsFixed(0)}';
}

class NavItem {
  final IconData icon;
  final String   label;
  const NavItem({required this.icon, required this.label});
}