import 'package:aira/common/common.dart';
import 'package:aira/features/features.dart';

final allTime = FilterOptionModel(
  label: 'All Time',
  transactionDate: TransactionDate.allTime,
);

final List<FilterOptionModel> filterOptions = [
  allTime,
];
