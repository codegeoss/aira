import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:flutter/material.dart';

final today = FilterOptionModel(
  label: 'Today',
  transactionDate: TransactionDate.today,
);

final yesterday = FilterOptionModel(
  label: 'Yesterday',
  transactionDate: TransactionDate.yesterday,
);

final oneWeek = FilterOptionModel(
  label: '1 week',
  transactionDate: TransactionDate.oneWeek,
);

final dateRange = FilterOptionModel(
  label: 'Date range',
  transactionDate: TransactionDate.dateRange,
  icon: Icons.keyboard_arrow_down,
);

final List<FilterOptionModel> filterOptions = [
  today,
  yesterday,
  oneWeek,
  dateRange,
];
