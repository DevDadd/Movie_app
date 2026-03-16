import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:movie_app/cubit/movie_cubit.dart';
import 'package:movie_app/cubit/user_cubit.dart';
import 'package:movie_app/di.dart';
import 'package:movie_app/features/home/views/google_login_page.dart';
import 'package:movie_app/features/home/views/movie_detail_page.dart';
import 'package:movie_app/features/home/views/search_page.dart';
import 'package:movie_app/my_home_page.dart';

class AppRouteConstant {
  AppRouteConstant._();

  static const String initial = '/';
  static const String movieDetailPage = '/movie-detail-page';
  static const String googleLoginPage = '/google-login-page';
  static const String searchPage = '/search-page';
  static const String myHomePage = '/my-home-page';

  // Nested Key
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
}

class AppRoutes {
  static final AppRoutes _singleton = AppRoutes._internal();

  factory AppRoutes() {
    return _singleton;
  }

  AppRoutes._internal();

  GoRouter router = GoRouter(
    initialLocation: AppRouteConstant.myHomePage,
    navigatorKey: AppRouteConstant.navigatorKey,
    routes: <RouteBase>[
      GoRoute(
        path: AppRouteConstant.initial,
        builder: (BuildContext context, GoRouterState state) {
          final UserCubit userCubit = getIt.get();
          return BlocProvider.value(value: userCubit, child: GoogleLoginPage());
        },
      ),

      GoRoute(
        path: AppRouteConstant.myHomePage,
        builder: (BuildContext context, GoRouterState state) {
          return MyHomePage();
        },
      ),
      GoRoute(
        path: AppRouteConstant.movieDetailPage,
        builder: (BuildContext context, GoRouterState state) {
          final MovieCubit movieCubit = getIt.get();
          return BlocProvider.value(
            value: movieCubit,
            child: MovieDetailPage(
              name: state.extra is String ? state.extra as String : " ",
            ),
          );
        },
      ),
      GoRoute(
        path: AppRouteConstant.searchPage,
        builder: (BuildContext context, GoRouterState state) {
          final MovieCubit movieCubit = getIt.get();
          return BlocProvider.value(value: movieCubit, child: SearchPage());
        },
      ),
    ],
  );
}
