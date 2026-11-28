import 'package:billing/screens/home/genral/terms%20and%20condition/purchase%20condition%20model/purchase_condition_event.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/purchase%20condition%20model/purchase_condition_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../database/local/db_helper.dart';
class PurchaseConditionBloc extends Bloc<PurchaseConditionEvent,PurchaseConditionState>{
  DbHelper dbHelper;
  PurchaseConditionBloc({required this.dbHelper}):super(PurchaseConditionInitialState()){
    on<AddPurchaseCondition>((event, emit)async{
      emit(PurchaseConditionLoadingState());

      bool check = await  dbHelper.addPurchaseCondition(newPurchaseConditionModel:event.addPurchaseCondition);
      if(check){
        var allData= await dbHelper.fetchPurchaseConditionModel();
        emit(PurchaseConditionLoadedState(mPurchaseConditionModel:allData));
      }
      else{
        emit(PurchaseConditionErrorState(error:"Not added!!"));
      }
    },);

    on<FetchPurchaseCondition>((event, emit)async{
      var allData = await dbHelper.fetchPurchaseConditionModel();
      emit(PurchaseConditionLoadedState(mPurchaseConditionModel:allData));
    },);
  }
}