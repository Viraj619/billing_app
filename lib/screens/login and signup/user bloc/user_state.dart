import '../../../database/local/models/user_model.dart';

abstract class UserState{}
class UserIntitiationState extends UserState{}
class UserLoadingState extends UserState{}
class UserLoadedState extends UserState{
  List<UserModel>mUserModel;
  UserLoadedState({required this.mUserModel});
}
class UserErrorState extends UserState{
  String error;
  UserErrorState({required this.error});
}