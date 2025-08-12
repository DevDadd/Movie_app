import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/cubit/movie_cubit.dart';
import 'package:movie_app/cubit/movie_state.dart';
import 'package:movie_app/cubit/settings_cubit.dart';
import 'package:movie_app/cubit/settings_state.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<SettingsCubit>().getIsDarkMode();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 72, 75, 92),
        title: const Center(
          child: Text('Settings Page', style: TextStyle(color: Colors.white)),
        ),
      ),
      backgroundColor: const Color.fromARGB(255, 61, 60, 60),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          return DropdownButton<bool>(
            value: state.isDarkMode,
            dropdownColor: Colors.grey[850],
            style: const TextStyle(color: Colors.white),
            items: const [
              DropdownMenuItem(value: false, child: Text("Light")),
              DropdownMenuItem(value: true, child: Text("Dark")),
            ],
            onChanged: (value) {
              if (value != null) {
                context.read<SettingsCubit>().setIsDarkMode(value);
                print(state.isDarkMode);
              }
            },
          );
        },
      ),
    );
  }
}
