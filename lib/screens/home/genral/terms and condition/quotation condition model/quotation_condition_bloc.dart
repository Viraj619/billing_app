import 'package:billing/screens/home/genral/terms%20and%20condition/quotation%20condition%20model/quotation_condition_event.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/quotation%20condition%20model/quotation_condition_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../database/local/db_helper.dart';

class QuotationConditionBloc extends Bloc<QuotationConditionEvent,QuotationConditionState>{
  DbHelper dbHelper;
  QuotationConditionBloc({required this.dbHelper}):super(QuotationConditionInitiationState()){
    on<AddQuotationConditionEvent>((event, emit)async{
      emit(QuotationConditionLoadingState());

      bool check = await  dbHelper.addQuotationCondition(newQuotationConditionModel:event.addQuotationConditionModel);
      if(check){
        var allData= await dbHelper.fetchQuotationCondition();
        emit(QuotationConditionLoadedState(mQuotationConditionModel:allData));
      }
      else{
        emit(QuotationConditionError(error:"Not added!!"));
      }
    },);

    on<FetchQuotationConditionEvent>((event, emit)async{
      var allData = await dbHelper.fetchQuotationCondition();
      emit(QuotationConditionLoadedState(mQuotationConditionModel:allData));
    },);
  }
}