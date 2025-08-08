import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/cubit/movie_cubit.dart';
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
  bool _isLoading = true;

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
        // Thử khởi tạo video player với delay
        await Future.delayed(Duration(milliseconds: 500));

        _videoPlayerController = VideoPlayerController.networkUrl(
          Uri.parse(link),
        );

        // Thêm listener để debug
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

        setState(() {
          _isLoading = false;
        });
      } else {
        throw Exception("Link video rỗng");
      }
    } catch (e) {
      print("Lỗi khi load video: $e");
      setState(() {
        _isLoading = false;
      });
    }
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
      body:
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _chewieController != null &&
                  _chewieController!.videoPlayerController.value.isInitialized
              ? Container(
                color: Colors.black,
                child: Chewie(controller: _chewieController!),
              )
              : const Center(child: Text('Không thể phát video')),
    );
  }
}
