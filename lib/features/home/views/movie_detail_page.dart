import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/cubit/movie_cubit.dart';
import 'package:movie_app/cubit/movie_state.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class MovieDetailPage extends StatefulWidget {
  MovieDetailPage({super.key, required this.name});
  String name;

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
      final link =
          movieCubit
              .state
              .movieEpisode
              ?.episodes
              ?.last
              .serverData
              ?.first
              .linkM3U8;
      if (link != null && link.isNotEmpty) {
        await Future.delayed(Duration(milliseconds: 500));

        _playVideo(link);
      } else {
        throw Exception("Link video rỗng");
      }
    } catch (e) {
      print("Lỗi khi load video: $e");
    }
  }

  Future<void> _playVideo(String link) async {
    _videoPlayerController?.pause();
    await _videoPlayerController?.dispose();
    _chewieController?.dispose();
    _videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(link));

    _videoPlayerController!.addListener(() {
      if (_videoPlayerController!.value.hasError) {
        print(
          'Video player error: ${_videoPlayerController!.value.errorDescription}',
        );
      }
    });

    await _videoPlayerController!.initialize();

    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController!,
      autoPlay: true, // Đổi thành false để tránh auto play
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
          return Column(
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,

                child:
                    _chewieController != null
                        ? Chewie(controller: _chewieController!)
                        : Center(child: CircularProgressIndicator()),
              ),
              SizedBox(height: 10),
              Expanded(
                child: GridView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 6,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    childAspectRatio: 1.4,
                  ),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        _playVideo(
                          state
                                  .movieEpisode
                                  ?.episodes![index]
                                  .serverData![0]
                                  .linkM3U8 ??
                              '',
                        );
                      },
                      child: Container(
                        alignment: Alignment.center,
                        color: Colors.grey,
                        child: Text('${index + 1}'),
                      ),
                    );
                  },
                  itemCount: state.movieEpisode?.episodes?.length ?? 0,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
