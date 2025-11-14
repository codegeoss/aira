// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get welcome => 'Welcome!';

  @override
  String get letsLogYouIn => 'Let\'s log you in';

  @override
  String get yourEmailAddress => 'Your email address';

  @override
  String get proceed => 'Proceed';

  @override
  String get dontHaveAnAccount => 'Don\'t have an account? ';

  @override
  String get register => 'Register';

  @override
  String get pleaseEnterAndConfirmYourEmail =>
      'Please enter and confirm your email address';

  @override
  String get enterEmail => 'Enter email address';

  @override
  String get emailAddress => 'Email address*';

  @override
  String get inputEmail => 'Input email address';

  @override
  String get inputValidEmail => 'Input a valid email address';
}
