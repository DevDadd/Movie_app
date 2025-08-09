import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/cubit/movie_cubit.dart';
import 'package:movie_app/cubit/movie_state.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class MovieDetailPage extends StatefulWidget {
  const MovieDetailPage({super.key, required this.name});
  final String name;

  @override
  State<MovieDetailPage> createState() => _MovieDetailPageState();
}

class _MovieDetailPageState extends State<MovieDetailPage> {
  late MovieCubit movieCubit;
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;

  @override
  void initState() {
    super.initState();
    movieCubit = context.read<MovieCubit>();
    initData();
  }

  Future<void> initData() async {
    try {
      await movieCubit.getMoviesByDetail(widget.name);

      final lastEpisode =
          movieCubit.state.movieEpisode?.episodes?.isNotEmpty == true
              ? movieCubit.state.movieEpisode!.episodes!.last
              : null;

      final link =
          lastEpisode?.serverData?.isNotEmpty == true
              ? lastEpisode!.serverData!.first.linkM3U8
              : null;

      if (link != null && link.isNotEmpty) {
        await Future.delayed(const Duration(milliseconds: 500));
        _playVideo(link);
      } else {
        debugPrint("Link video rỗng hoặc null");
      }
    } catch (e) {
      debugPrint("Lỗi khi load video: $e");
    }
  }

  Future<void> _playVideo(String link) async {
    _videoPlayerController?.pause();
    await _videoPlayerController?.dispose();
    _chewieController?.dispose();

    _videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(link));

    _videoPlayerController!.addListener(() {
      if (_videoPlayerController!.value.hasError) {
        debugPrint(
          'Video player error: ${_videoPlayerController!.value.errorDescription}',
        );
      }
    });

    await _videoPlayerController!.initialize();

    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController!,
      autoPlay: true,
      looping: false,
      aspectRatio: 16 / 9,
      pauseOnBackgroundTap: true,
      showControls: true,
    );

    setState(() {});
  }

  @override
  void dispose() {
    _videoPlayerController?.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocBuilder<MovieCubit, MovieState>(
        builder: (context, state) {
          final description =
              state.movieEpisode?.movie?.content ?? 'No description available';

          final episodes = state.movieEpisode?.episodes ?? [];

          return Column(
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child:
                    _chewieController != null
                        ? Chewie(controller: _chewieController!)
                        : const Center(child: CircularProgressIndicator()),
              ),
              const SizedBox(height: 10),

              // Description label
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    "Description:",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),

              // Scrollable description with max height
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 150),
                  child: SingleChildScrollView(
                    child: Text(
                      description,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              if (episodes.length > 1)
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 6,
                          mainAxisSpacing: 15,
                          crossAxisSpacing: 15,
                          childAspectRatio: 1.4,
                        ),
                    itemCount: episodes.length,
                    itemBuilder: (context, index) {
                      final episode = episodes[index];
                      final episodeLink =
                          episode.serverData?.isNotEmpty == true
                              ? episode.serverData!.first.linkM3U8 ?? ''
                              : '';

                      return GestureDetector(
                        onTap: () {
                          if (episodeLink.isNotEmpty) {
                            _playVideo(episodeLink);
                          } else {
                            debugPrint("Episode $index has no link");
                          }
                        },
                        child: Container(
                          alignment: Alignment.center,
                          color: Colors.grey,
                          child: Text('${index + 1}'),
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
}
