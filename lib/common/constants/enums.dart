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
  allTime;

  @override
  String toString() {
    switch (this) {
      case TransactionDate.allTime:
        return 'All Time';
    }
  }
}

enum UserTheme { light, dark }

enum Language {
  english,
  swahili;

  @override
  String toString() {
    switch (this) {
      case Language.english:
        return 'en';
      case Language.swahili:
        return 'sw';
    }
  }
}
