import 'package:flutter/material.dart';
import 'package:movie_app/features/home/views/history_page_provider.dart';
import 'package:movie_app/features/home/views/home_page_provider.dart';
import 'package:movie_app/features/home/views/setting_page_provider.dart';

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key, this.index = 1});
  int? index;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int indexSelected = 1;
  List<Widget> pages = [
    HistoryPageProvider(),
    HomePageProvider(),
    SettingPageProvider(),
  ];

  @override
  void initState() {
    super.initState();
    indexSelected = widget.index ?? 1;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[indexSelected],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indexSelected,
        backgroundColor: Colors.indigo,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        onTap: (value) {
          setState(() {
            indexSelected = value;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Setting"),
        ],
      ),
    );
  }
}
