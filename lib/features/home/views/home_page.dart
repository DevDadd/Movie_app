import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/common/widget/content_widget.dart';
import 'package:movie_app/cubit/movie_cubit.dart';
import 'package:movie_app/cubit/movie_state.dart';
import 'package:movie_app/features/home/views/movie_detail_page.dart';
import 'package:movie_app/features/home/views/search_page.dart';
import 'package:movie_app/features/settings/views/settings_page.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController controller = PageController();
  late MovieCubit movieCubit;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    movieCubit = context.read<MovieCubit>();
    movieCubit.getMovies();
    movieCubit.getMoviesSingle();
    movieCubit.getMoviesSerie();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildHomeContent(),
      const SettingsPage(), // Đã xóa SearchPage ở đây
    ];

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 61, 60, 60),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 72, 75, 92),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/images/logo.png'),
        ),
        title: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SearchPage()),
            );
          },
          child: Container(
            height: MediaQuery.of(context).size.height * 0.05,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: const [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Search...",
                      style: TextStyle(color: Colors.white, fontSize: 15),
                    ),
                  ),
                ),
                Icon(Icons.search, color: Colors.white, size: 20),
              ],
            ),
          ),
        ),
      ),
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: const Color.fromARGB(255, 72, 75, 92),
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return SingleChildScrollView(
      child: BlocBuilder<MovieCubit, MovieState>(
        builder: (context, state) {
          final moviesList = state.moviesList?.items ?? [];
          final movieDetailItems = state.moviedetail?.data?.items ?? [];
          final movieSerieItems = state.movieserie?.data?.items ?? [];

          return Column(
            children: [
              const SizedBox(height: 12),
              if (moviesList.isNotEmpty)
                SizedBox(
                  height: 180,
                  child: PageView.builder(
                    controller: controller,
                    itemCount: moviesList.length,
                    itemBuilder: (context, index) {
                      final movie = moviesList[index];
                      return GestureDetector(
                        onTap: () {
                          final slug = movie.slug ?? '';
                          if (slug.isNotEmpty) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MovieDetailPage(name: slug),
                              ),
                            );
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.network(
                              movie.thumbUrl ?? '',
                              errorBuilder:
                                  (_, __, ___) =>
                                      const Center(child: Icon(Icons.error)),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

              const SizedBox(height: 10),

              if (moviesList.isNotEmpty)
                SmoothPageIndicator(
                  controller: controller,
                  count: moviesList.length,
                  effect: const WormEffect(
                    activeDotColor: Colors.red,
                    dotColor: Colors.grey,
                    dotHeight: 8,
                    dotWidth: 8,
                    spacing: 6,
                  ),
                ),

              const SizedBox(height: 20),

              _buildSectionTitle("Movie"),

              const SizedBox(height: 10),

              if (movieDetailItems.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 9,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 15,
                          crossAxisSpacing: 15,
                          childAspectRatio: 0.6,
                        ),
                    itemBuilder: (context, index) {
                      final movie = movieDetailItems[index];
                      return GestureDetector(
                        onTap: () {
                          final slug = movie.slug ?? '';
                          if (slug.isNotEmpty) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MovieDetailPage(name: slug),
                              ),
                            );
                          }
                        },
                        child: ContentWidget(
                          imageurl: movie.posterUrl ?? '',
                          title: movie.name ?? '',
                        ),
                      );
                    },
                  ),
                ),

              const SizedBox(height: 20),

              _buildSectionTitle("Series Movie"),

              const SizedBox(height: 10),

              if (movieSerieItems.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 9,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 15,
                          crossAxisSpacing: 15,
                          childAspectRatio: 0.6,
                        ),
                    itemBuilder: (context, index) {
                      final movie = movieSerieItems[index];
                      return GestureDetector(
                        onTap: () {
                          final slug = movie.slug ?? '';
                          if (slug.isNotEmpty) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MovieDetailPage(name: slug),
                              ),
                            );
                          }
                        },
                        child: ContentWidget(
                          title: movie.name ?? '',
                          imageurl: movie.posterUrl ?? '',
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Row(
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward, color: Colors.white, size: 18),
          ],
        ),
      ),
    );
  }
}
