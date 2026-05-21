import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

part 'theme_event.dart';
part 'theme_state.dart';
part 'theme_bloc.freezed.dart';
part 'theme_bloc.g.dart';

/// [ThemeBloc] manages the application' global theme state, including
/// light/dark mode toggling and system theme synchronization.
class ThemeBloc extends HydratedBloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(const ThemeState()) {
    on<ThemeModeChanged>((event, emit) {
      emit(
        state.copyWith(isDarkMode: event.isDarkMode, isFollowSystemMode: false),
      );
    });
    on<ThemeModeFollowsSystemChanged>((event, emit) {
      emit(state.copyWith(isFollowSystemMode: event.isFollowsSystem));
    });
  }

  @override
  ThemeState? fromJson(Map<String, dynamic> json) => ThemeState.fromJson(json);

  @override
  Map<String, dynamic>? toJson(ThemeState state) => state.toJson();
}
