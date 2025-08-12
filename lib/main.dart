import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:movie_app/cubit/movie_cubit.dart';
import 'package:movie_app/cubit/settings_cubit.dart';
import 'package:movie_app/cubit/user_cubit.dart';
import 'package:movie_app/features/home/views/google_login_page.dart';
import 'package:movie_app/firebase_options.dart';
import 'package:movie_app/generated/l10n.dart';
import 'package:movie_app/local/app_preferences.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await AppPreferences.init();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SettingsCubit()),
        BlocProvider(create: (context) => MovieCubit()),
        BlocProvider(create: (context) => UserCubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    context.read<SettingsCubit>().getIsDarkMode();
    context.read<SettingsCubit>().getIsEnglish();
  }

  Future<void> initData() async {}

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme:
          context.watch<SettingsCubit>().state.isDarkMode
              ? ThemeData.dark()
              : ThemeData.light(),
      locale: context.watch<SettingsCubit>().state.locale,
      localizationsDelegates: [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      home: GoogleLoginPage(),
    );
  }
}
