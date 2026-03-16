import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:movie_app/cubit/user_state.dart';
import 'package:movie_app/models/user.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(const UserState());
  void setUser(UserModel user) {
    emit(state.copyWith(users: user));
  }

  void clearUser() {
    emit(state.copyWith(users: null));
  }
}
