import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:equatable/equatable.dart';
import 'package:movie_app/models/user.dart';
part 'user_state.g.dart';

@CopyWith()
class UserState extends Equatable {
  final UserModel? users;

  const UserState({this.users});

  @override
  List<Object?> get props => [users];
}
