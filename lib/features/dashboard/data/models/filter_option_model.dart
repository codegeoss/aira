import 'package:aira/common/common.dart';
import 'package:material_ui/material_ui.dart';

class FilterOptionModel {
  new({required this.label, required this.transactionDate, this.icon});

  final String label;
  final TransactionDate transactionDate;
  final IconData? icon;
}
