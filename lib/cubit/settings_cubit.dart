import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:movie_app/cubit/settings_state.dart';
import 'package:movie_app/local/app_preferences.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(SettingsState());

  void setIsDarkMode(bool isDarkMode) {
    emit(state.copyWith(isDarkMode: isDarkMode));
    AppPreferences.setIsDarkMode(isDarkMode);
  }

  void getIsDarkMode() {
    emit(state.copyWith(isDarkMode: AppPreferences.instance.isDarkMode));
  }
}
