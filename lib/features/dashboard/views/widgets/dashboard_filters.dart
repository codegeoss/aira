import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:flutter/material.dart';

class DashboardFilters extends StatefulWidget {
  const DashboardFilters({
    required this.onTapToday,
    required this.onTapYesterday,
    required this.onTapOneWeek,
    required this.onTapDateRange,
    this.selectedDate,
    super.key,
  });

  final VoidCallback onTapToday;
  final VoidCallback onTapYesterday;
  final VoidCallback onTapOneWeek;
  final VoidCallback onTapDateRange;
  final TransactionDate? selectedDate;

  @override
  State<DashboardFilters> createState() => _DashboardFiltersState();
}

class _DashboardFiltersState extends State<DashboardFilters> {
  // Date enum
  TransactionDate? _transactionDate;

  @override
  void initState() {
    super.initState();
    _transactionDate = widget.selectedDate ?? TransactionDate.today;
  }

  void _onFilterTap(TransactionDate transactionDate, VoidCallback onTap) {
    setState(() {
      _transactionDate = widget.selectedDate ?? transactionDate;
    });
    onTap();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final option in filterOptions)
                GestureDetector(
                  onTap: () {
                    _onFilterTap(option.transactionDate, () async {
                      switch (option.transactionDate) {
                        case TransactionDate.today:
                          widget.onTapToday();
                        case TransactionDate.yesterday:
                          widget.onTapYesterday();
                        case TransactionDate.oneWeek:
                          widget.onTapOneWeek();
                        case TransactionDate.dateRange:
                          widget.onTapDateRange();
                      }
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(
                      right: 10,
                    ),
                    child: Container(
                      width: option.transactionDate == TransactionDate.dateRange
                          ? 140
                          : 90,
                      height: 40,
                      decoration: BoxDecoration(
                        color: _transactionDate == option.transactionDate
                            ? AppColors.customIndigo
                            : AppColors.white,
                        border: Border.all(
                          color: _transactionDate == option.transactionDate
                              ? AppColors.customIndigo
                              : AppColors.gray4,
                        ),
                        borderRadius: const BorderRadius.all(
                          Radius.circular(10),
                        ),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (option.label.isNotEmpty) ...[
                              //show loading indicator if onTap is executing
                              /* const SizedBox(
                                height: 24,
                                width: 14,
                                child: CircularProgressIndicator(
                                  color: AppColors.customIndigo,
                                ),
                              ), */
                              Text(
                                option.label,
                                style: TextStyle(
                                  color:
                                      _transactionDate == option.transactionDate
                                      ? AppColors.white
                                      : AppColors.gray4,
                                  fontSize: 14,
                                  fontWeight:
                                      _transactionDate == option.transactionDate
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                              if (option.icon != null)
                                Icon(
                                  option.icon,
                                  color:
                                      _transactionDate == option.transactionDate
                                      ? AppColors.white
                                      : AppColors.gray4,
                                ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
