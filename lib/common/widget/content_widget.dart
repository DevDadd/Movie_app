import 'package:flutter/material.dart';

class ContentWidget extends StatelessWidget {
  //   final String imageURL;
  final String title;
  const ContentWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Container(
            height: MediaQuery.of(context).size.height * 0.2,
            width: MediaQuery.of(context).size.width * 2,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        SizedBox(height: 5),
        Text(title, style: TextStyle(color: Colors.white)),
      ],
    );
  }
}
