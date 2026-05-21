import 'package:core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/features/app/blocs/theme/theme_bloc.dart';
import 'package:flutter_clean_architecture/l10n/l10n.dart';
import 'package:flutter_clean_architecture/routing/app_router.dart';
import 'package:shared_ui/shared_ui.dart';

final AppRouter appRouter = sl<AppRouter>();

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ThemeBloc>(
      create: (context) => sl<ThemeBloc>(),
      child: const _AppView(),
    );
  }
}

class _AppView extends StatelessWidget {
  const _AppView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        return MaterialApp.router(
          routerConfig: appRouter.config(),
          // theme: ThemeData(
          //   appBarTheme: AppBarTheme(
          //     backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          //   ),
          //   useMaterial3: true,
          // ),
          themeMode: state.isFollowSystemMode
              ? .system
              : state.isDarkMode
              ? .dark
              : .light,
          theme: AppTheme.light,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          darkTheme: AppTheme.dark,
        );
      },
    );
  }
}
