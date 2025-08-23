import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/cubit/settings_cubit.dart';
import 'package:movie_app/cubit/settings_state.dart';
import 'package:movie_app/cubit/user_cubit.dart';
import 'package:movie_app/cubit/user_state.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  void initState() {
    super.initState();
    context.read<SettingsCubit>().getIsDarkMode();
    context.read<SettingsCubit>().getIsEnglish();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 61, 60, 60),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, settingsState) {
          return BlocBuilder<UserCubit, UserState>(
            builder: (context, userState) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (userState.users != null &&
                        userState.users!.avatarUrl.isNotEmpty)
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: NetworkImage(
                          userState.users?.avatarUrl ?? "",
                        ),
                      )
                    else
                      const CircleAvatar(
                        radius: 40,
                        child: Icon(Icons.person, size: 40),
                      ),
                    const SizedBox(height: 20),
                    Text(
                      userState.users?.name ?? " ",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),

                    // Dropdown đổi theme
                    DropdownButton<bool>(
                      value: settingsState.isDarkMode,
                      items: const [
                        DropdownMenuItem(value: true, child: Text("Light")),
                        DropdownMenuItem(value: false, child: Text("Dark")),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          context.read<SettingsCubit>().setIsDarkMode(value);
                        }
                      },
                    ),

                    const SizedBox(height: 20),

                    // Dropdown đổi ngôn ngữ
                    DropdownButton<Locale>(
                      value: settingsState.locale,
                      items: const [
                        DropdownMenuItem(
                          value: Locale("vi"),
                          child: Text("Vietnamese"),
                        ),
                        DropdownMenuItem(
                          value: Locale("en"),
                          child: Text("English"),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          context.read<SettingsCubit>().setIsEnglish(value);
                        }
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
