import 'package:billing/screens/login%20and%20signup/user%20bloc/user_event.dart';
import 'package:billing/screens/login%20and%20signup/user%20bloc/user_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../database/local/db_helper.dart';

class UserBloc extends Bloc<UserEvent,UserState>{
  DbHelper dbHelper;
  UserBloc({required this.dbHelper}):super(UserIntitiationState()){
    on<UserAdd>((event, emit)async{
      emit(UserLoadingState());
      bool check = await dbHelper.addUser(newUser:event.addUser);
      if(check){
        var allUser= await dbHelper.fetchUserData();
        emit(UserLoadedState(mUserModel: allUser));
      }
      else{
        emit(UserErrorState(error:"Not Added!!!"));
      }
    },);

    /// fetch
    on<FetchUser>((event, emit)async{
      var allPurchase = await dbHelper.fetchUserData();
      emit(UserLoadedState(mUserModel: allPurchase));
    },);
  }
}