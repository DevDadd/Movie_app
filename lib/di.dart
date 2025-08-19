import 'package:get_it/get_it.dart';
import 'package:movie_app/cubit/movie_cubit.dart';
import 'package:movie_app/cubit/settings_cubit.dart';
import 'package:movie_app/cubit/user_cubit.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerSingleton<MovieCubit>(MovieCubit());
  getIt.registerSingleton<UserCubit>(UserCubit());
  getIt.registerSingleton<SettingsCubit>(SettingsCubit());
}
