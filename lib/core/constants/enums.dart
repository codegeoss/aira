enum BuildFlavour {
  development,
  staging,
  production;

  @override
  String toString() {
    switch (this) {
      case BuildFlavour.development:
        return 'development';
      case BuildFlavour.staging:
        return 'staging';
      case BuildFlavour.production:
        return 'production';
    }
  }
}

enum TransactionDate {
  today,
  yesterday,
  oneWeek,
  dateRange;

  @override
  String toString() {
    switch (this) {
      case TransactionDate.today:
        return 'Today';
      case TransactionDate.yesterday:
        return 'Yesterday';
      case TransactionDate.oneWeek:
        return 'One week';
      case TransactionDate.dateRange:
        return 'Date range';
    }
  }
}
