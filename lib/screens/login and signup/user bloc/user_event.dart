import '../../../database/local/models/user_model.dart';

abstract class UserEvent{}

class UserAdd extends UserEvent{
  UserModel addUser;
  UserAdd({required this.addUser});
}

class FetchUser extends UserEvent{}