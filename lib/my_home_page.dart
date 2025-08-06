import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/cubit/settings_cubit.dart';
import 'package:movie_app/generated/l10n.dart';
import 'package:movie_app/local/app_preferences.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
    // AppPreferences.setIsDarkMode(true);
  }

  @override
  Widget build(BuildContext context) {
    final SettingsCubit settingsCubit = context.watch();
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: () {
              settingsCubit.setIsDarkMode(!settingsCubit.state.isDarkMode);
            },
            child: Text('data'),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              settingsCubit.setIsEnglish(
                settingsCubit.state.locale.languageCode == 'en'
                    ? Locale('vi')
                    : Locale('en'),
              );
            },
            child: Text('Change Language'),
          ),
          Center(child: Text(S.current.hello)),
        ],
      ),
    );
  }
}
