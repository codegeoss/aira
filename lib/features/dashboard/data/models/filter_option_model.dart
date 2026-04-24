import 'package:aira/common/common.dart';
import 'package:flutter/material.dart';

class FilterOptionModel {
  FilterOptionModel({
    required this.label,
    required this.transactionDate,
    this.icon,
  });

  final String label;
  final TransactionDate transactionDate;
  final IconData? icon;
}
