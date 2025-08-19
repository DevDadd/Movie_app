import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/cubit/settings_cubit.dart';
import 'package:movie_app/cubit/user_cubit.dart';
import 'package:movie_app/di.dart';
import 'package:movie_app/features/settings/views/settings_page.dart';

class SettingPageProvider extends StatelessWidget {
  const SettingPageProvider({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsCubit settingsCubit = getIt.get();
    final UserCubit userCubit = getIt.get();
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: settingsCubit),
        BlocProvider.value(value: userCubit),
      ],
      child: SettingsPage(),
    );
  }
}
