import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_clean_architecture/features/app/blocs/theme/theme_bloc.dart';
import 'package:flutter_clean_architecture/features/todos/todos_injector.dart';
import 'package:flutter_clean_architecture/routing/app_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> setupInjector() async {
  // Core injector
  sl
    /// App Router
    ..registerSingleton<AppRouter>(AppRouter())
    /// SharedPreferences
    ..registerSingletonAsync<SharedPreferences>(
      SharedPreferences.getInstance,
    )
    /// Storages
    ..registerSingletonWithDependencies<SharedPrefsStorage>(
      () => SharedPrefsStorage(sl<SharedPreferences>()),
      dependsOn: [SharedPreferences],
    )
    /// Services
    ..registerSingletonWithDependencies<TokenManager>(
      () => TokenLocalManagerImpl(sl<SharedPrefsStorage>()),
      dependsOn: [SharedPrefsStorage],
    )
    /// Dio Interceptors
    ..registerSingleton<LogInterceptor>(LogInterceptor())
    ..registerSingletonWithDependencies<AuthInterceptor>(
      () => AuthInterceptor(
        tokenManager: sl<TokenManager>(),
      ),
      dependsOn: [TokenManager],
    )
    /// Core api client
    ..registerLazySingleton<BaseHttpClient>(
      () => BaseHttpClient(
        baseUrl: 'https://dummyjson.com',
        interceptors: [
          // sl<AuthInterceptor>(),
          sl<LogInterceptor>(),
        ],
      ),
    )
    /// Global bloc
    ..registerFactory<ThemeBloc>(ThemeBloc.new);
    

  initTodosInjector();
}
