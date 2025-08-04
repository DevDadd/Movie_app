import 'package:flutter/material.dart';
import 'package:movie_app/core/contains.dart';
import 'package:movie_app/generated/l10n.dart';
import 'package:movie_app/local/app_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() async {
    // TODO: implement initState
    super.initState();
    AppPreferences.setIsDarkMode(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text(S.current.hello)));
  }
}
