import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'change_language_cubit.freezed.dart';
part 'change_language_state.dart';

class ChangeLanguageCubit extends Cubit<ChangeLanguageState> {
  ChangeLanguageCubit({required HiveService hiveService})
    : super(const ChangeLanguageState.initial()) {
    _hiveService = hiveService;
  }

  late HiveService _hiveService;

  void retrieveLanguage() {
    final storedLanguage = _hiveService.retrieveLanguage();
    emit(ChangeLanguageState.loaded(language: storedLanguage));
  }

  void changeLanguage(Language language) {
    emit(const ChangeLanguageState.loading());
    _hiveService.persistLanguage(language);
    final storedLanguage = _hiveService.retrieveLanguage()!;
    emit(ChangeLanguageState.loaded(language: storedLanguage));
  }
}
