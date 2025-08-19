import 'package:flutter/material.dart';

class SettingWidget extends StatelessWidget {
  const SettingWidget({super.key, required this.icons, required this.title});
  final IconData icons;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Row(children: [Icon(icons), SizedBox(width: 10), Text(title)]);
  }
}
