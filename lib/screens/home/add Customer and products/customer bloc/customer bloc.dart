import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../database/local/db_helper.dart';
import 'customer event.dart';
import 'customer state.dart';

class CustomberBloc extends Bloc<CustomerEvent,CustomerState>{
  DbHelper dbHelper;
  CustomberBloc({required this.dbHelper}):super(InitiationState()){
    on<AddCustomerEvent>((event, emit)async{
      emit(InitiationState());
      bool check= await dbHelper.addCustomer(newAdd:event.addCustomer);
      if(check){
        var allCustomer= await dbHelper.fetchCustomerData();
        emit(CustomerLoadedState(mCustomerModel: allCustomer));
      }else{
        emit(CustomerErrorState(error:"Not added!!"));
      }
    },);

    on<FetchAllCustomer>((event,emit)async{
      var allCustomer=await dbHelper.fetchCustomerData();
      emit(CustomerLoadedState(mCustomerModel:allCustomer));
    });
  }
}