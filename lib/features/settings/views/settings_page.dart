import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/common/widget/setting_widget.dart';
import 'package:movie_app/cubit/movie_cubit.dart';
import 'package:movie_app/cubit/movie_state.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<IconData> icons = [Icons.switch_access_shortcut, Icons.language];
    final List<String> titleList = ["Theme", "Language"];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 72, 75, 92),
        title: const Center(
          child: Text('Settings Page', style: TextStyle(color: Colors.white)),
        ),
      ),
      backgroundColor: const Color.fromARGB(255, 61, 60, 60),
      body: BlocBuilder<MovieCubit, MovieState>(
        builder: (context, state) {
          return Center(
            // Giữa cả ngang và dọc
            child: Column(
              mainAxisSize: MainAxisSize.min, // Chỉ chiếm đủ chỗ
              children: List.generate(state.iconsList.length, (index) {
                return SettingWidget(
                  icons: icons[index],
                  title: titleList[index],
                );
              }),
            ),
          );
        },
      ),
    );
  }
}
