import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/web.dart';
import 'package:movie_app/di.dart';
import 'package:movie_app/features/home/views/history_page_provider.dart';
import 'package:movie_app/features/home/views/home_page_provider.dart';
import 'package:movie_app/features/home/views/setting_page_provider.dart';
import 'package:movie_app/router/go_router.dart';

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
  final Logger logger = getIt.get();

  @override
  void initState() {
    super.initState();
    indexSelected = widget.index ?? 1;

    // Kiểm tra nếu app được mở từ thông báo
    FirebaseMessaging.instance.getInitialMessage().then((message) {
   
      if (message?.data['type'] == 'watchAMovie' &&
          message?.data['slug'] != null) {
        logger.i('đã có dữ liêuj');
        final String slug = message?.data['slug'];
        logger.i(slug);
        context.push(AppRouteConstant.movieDetailPage, extra: slug);
        return;
      }

    });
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
