part of 'theme_bloc.dart';

@freezed
sealed class ThemeEvent with _$ThemeEvent {
  const factory ThemeEvent.modeChanged({required bool isDarkMode}) =
      ThemeModeChanged;
  const factory ThemeEvent.modeFollowsSystemChanged({
    required bool isFollowsSystem,
  }) = ThemeModeFollowsSystemChanged;
}
