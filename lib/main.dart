import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/cubit/theme/get_cubit.dart';
import 'core/cubit/theme/get_state.dart';
import 'core/navigation/navigation_manager.dart';
import 'core/navigation/routes.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/app_initializer.dart';
import 'core/utils/constant/const_variables.dart';


void main() async {
  try {
     await AppInitializer.initialize();
    runApp(const MyApp());
  } catch (e) {
    debugPrint('Initialization error: $e');
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyLocalization(
      supportedLocales: const [Locale('ar'), Locale('en')],
      path: 'assets/translations',
      fallbackLocale: const Locale('ar'),
      startLocale: const Locale('ar'),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => GetThemeCubit()..initTheme()),

        ],
        child: BlocBuilder<GetThemeCubit, GetThemeState>(
          builder: (context, state) {
            return LayoutBuilder(
              builder: (context, constraints) {
                wd = constraints.maxWidth;
                ht = constraints.maxHeight;
                return MaterialApp(
                  debugShowCheckedModeBanner: false,
                  theme: lightMode,
                  localizationsDelegates: context.localizationDelegates,
                  supportedLocales: context.supportedLocales,
                  locale: context.locale,
                  darkTheme: darkMode,
                  themeMode:
                  BlocProvider.of<GetThemeCubit>(context).isDark
                      ? ThemeMode.dark
                      : ThemeMode.light,
                  navigatorKey: NavigationManager.navigationKey,
                  routes: AppRouter.routes,
                  // initialRoute: AppRouter.bottomNavBarViewRoute,
                );
              },
            );
          },
        ),
      ),
    );
  }
}