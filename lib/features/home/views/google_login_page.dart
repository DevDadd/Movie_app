import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:logger/web.dart';
import 'package:movie_app/cubit/user_cubit.dart';
import 'package:movie_app/features/home/views/home_page.dart';
import 'package:movie_app/models/user.dart';
import 'package:movie_app/my_home_page.dart';
import 'package:movie_app/router/go_router.dart';

class GoogleLoginPage extends StatelessWidget {
  const GoogleLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    var logger = Logger();

    return Scaffold(
      body: Center(
        child: TextButton(
          onPressed: () async {
            final GoogleSignIn googleSignIn = GoogleSignIn();
            try {
              final GoogleSignInAccount? user = await googleSignIn.signIn();
              googleSignIn.signOut();
              if (user != null) {
                final usermodel = UserModel(
                  name: user.displayName ?? "",
                  avatarUrl: user.photoUrl ?? "",
                );
                context.read<UserCubit>().setUser(usermodel);
                context.push(AppRouteConstant.myHomePage);
              } else {
                print("Signed In Failed");
              }
            } catch (e) {
              logger.e(e);
            }
          },
          child: Text("Login"),
        ),
      ),
    );
  }
}
