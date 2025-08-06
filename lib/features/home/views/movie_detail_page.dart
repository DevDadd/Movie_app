import 'package:flutter/material.dart';

class MovieDetailPage extends StatelessWidget {
  MovieDetailPage({super.key, required this.slug});
  String slug;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(), body: Center(child: Text(slug)));
  }
}
