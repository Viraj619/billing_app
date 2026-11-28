import 'package:billing/screens/home/genral/terms%20and%20condition/proforma_condition_bloc/proforma_condition_event.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/proforma_condition_bloc/proforma_condition_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../database/local/db_helper.dart';


class ProformaConditionBloc extends Bloc<ProformaConditionEvent,ProformaConditionState>{
  DbHelper dbHelper;
  ProformaConditionBloc({required this.dbHelper}):super(ProformaConditionInitialState()){
    on<AddProformaCondition>((event, emit)async{
      emit(ProformaConditionLoadingState());

      bool check = await  dbHelper.addProformaCondition(newProformaConditionModel:event.addProformaCondition);
      if(check){
        var allData= await dbHelper.fetchProformaConditionModel();
        emit(ProformaConditionLoadedState(mProformaConditionModel:allData));
      }
      else{
        emit(ProformaConditionErrorState(error:"Not added!!"));
      }
    },);
    on<FetchProformaCondition>((event, emit)async{
      var allData = await dbHelper.fetchProformaConditionModel();
      emit(ProformaConditionLoadedState(mProformaConditionModel:allData));
    },);
  }
}