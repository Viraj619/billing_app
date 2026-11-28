import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../database/local/db_helper.dart';
import 'delivery_condition_event.dart';
import 'delivery_condition_state.dart';

class DeliveryConditionBloc extends Bloc<DeliveryConditionEvent,DeliveryConditionState>{
  DbHelper dbHelper;
  DeliveryConditionBloc({required this.dbHelper}):super(DeliveryConditionInitialState()){
    on<AddDeliveryCondition>((event, emit)async{
      emit(DeliveryConditionLoadingState());

      bool check = await  dbHelper.addDeliveryConditionModel(newDeliveryConditionModel:event.addDeliveryCondition);
      if(check){
        var allData= await dbHelper.fetchDeliveryConditionModel();
        emit(DeliveryConditionLoadedState(mDeliveryConditionModel:allData));
      }
      else{
        emit(DeliveryConditionErrorState(error:"Not added!!"));
      }
    },);

    on<FetchDeliveryCondition>((event, emit)async{
      var allData = await dbHelper.fetchDeliveryConditionModel();
      emit(DeliveryConditionLoadedState(mDeliveryConditionModel:allData));
    },);
  }
}