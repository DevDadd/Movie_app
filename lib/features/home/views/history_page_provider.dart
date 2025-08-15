import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/cubit/movie_cubit.dart';
import 'package:movie_app/di.dart';
import 'package:movie_app/features/home/views/history_page.dart';

class HistoryPageProvider extends StatelessWidget {
  const HistoryPageProvider({super.key});

  @override
  Widget build(BuildContext context) {
    final MovieCubit movieCubit = getIt.get();
    return BlocProvider.value(value: movieCubit, child: HistoryPage());
  }
}
