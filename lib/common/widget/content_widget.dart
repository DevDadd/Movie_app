import 'package:flutter/material.dart';

class ContentWidget extends StatelessWidget {
  final String title;
  final String imageurl;

  const ContentWidget({super.key, required this.title, required this.imageurl});

  @override
  Widget build(BuildContext context) {
    final fullUrl =
        imageurl.startsWith("http")
            ? imageurl
            : "https://phimimg.com/${imageurl.startsWith("/") ? imageurl.substring(1) : imageurl}";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              fullUrl,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress != null) {
                  return Center(child: CircularProgressIndicator());
                } else {
                  return child;
                }
              },
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(title, overflow: TextOverflow.ellipsis),
      ],
    );
  }
}
