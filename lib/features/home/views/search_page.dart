import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/common/widget/content_widget.dart';
import 'package:movie_app/cubit/movie_cubit.dart';
import 'package:movie_app/cubit/movie_state.dart';
import 'package:movie_app/features/home/views/movie_detail_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late TextEditingController searchController;
  late MovieCubit movieCubit;

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
    movieCubit = context.read<MovieCubit>();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _onSearch() {
    final keyword = searchController.text.trim();
    if (keyword.isNotEmpty) {
      movieCubit.getMoviesBySearch(keyword);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 61, 60, 60),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 72, 75, 92),
        title: Container(
          height: MediaQuery.of(context).size.height * 0.05,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: TextField(
                      controller: searchController,
                      style: const TextStyle(color: Colors.white),
                      cursorColor: Colors.white,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: "Search...",
                        hintStyle: TextStyle(color: Colors.white70),
                      ),
                      onSubmitted: (_) => _onSearch(),
                    ),
                  ),
                ),
              ),
              const Icon(Icons.search, color: Colors.white, size: 20),
            ],
          ),
        ),
      ),
      body: BlocBuilder<MovieCubit, MovieState>(
        builder: (context, state) {
          final movieSearch = state.movieSearch;

          if (movieSearch?.status == "success") {
            final items = movieSearch?.data?.items ?? [];

            if (items.isEmpty) {
              return const Center(child: Text("No results found."));
            }
            return GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 0.62,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final movie = items[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) =>
                                MovieDetailPage(name: movie.slug ?? " "),
                      ),
                    );
                  },
                  child: ContentWidget(
                    title: movie.name ?? " ",
                    imageurl: movie.thumbUrl ?? " ",
                  ),
                );
              },
            );
          } else {
            return const Center(child: Text("Please enter a search term."));
          }
        },
      ),
    );
  }
}
