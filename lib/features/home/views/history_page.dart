import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/common/widget/content_widget.dart';
import 'package:movie_app/cubit/movie_cubit.dart';
import 'package:movie_app/cubit/movie_state.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  late MovieCubit movieCubit;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 61, 60, 60),
      appBar: AppBar(
        centerTitle: true,
        title: Text("History Page", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 72, 75, 92),
      ),
      body: BlocBuilder<MovieCubit, MovieState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.history.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                childAspectRatio: 0.6,
              ),
              itemBuilder: (context, index) {
                final item = state.history[index];
                return ContentWidget(
                  title: item.name ?? "No name",
                  imageurl: item.posterUrl ?? "",
                );
              },
            ),
          );
        },
      ),
    );
  }
}
