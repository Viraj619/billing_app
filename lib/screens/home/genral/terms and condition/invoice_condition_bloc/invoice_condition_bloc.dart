import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../database/local/db_helper.dart';
import 'invoice_condition_event.dart';
import 'invoice_condition_state.dart';


class InvoiceConditionBloc extends Bloc<InvoiceConditionEvent,InvoiceConditionState>{
  DbHelper dbHelper;
  InvoiceConditionBloc({required this.dbHelper}):super(InvoiceConditionInitialState()){
    on<AddInvoiceCondition>((event, emit)async{
      emit(InvoiceConditionLoadingState());

      bool check = await  dbHelper.addInvoiceCondition(newInvoiceConditionModel:event.addInvoiceCondition);
      if(check){
        var allData= await dbHelper.fetchInvoiceCondition();
        emit(InvoiceConditionLoadedState(mInvoiceConditionModel:allData));
      }
      else{
        emit(InvoiceConditionErrorState(error:"Not added!!"));
      }
    },);

    on<FetchInvoiceCondition>((event, emit)async{
      var allData = await dbHelper.fetchInvoiceCondition();
      emit(InvoiceConditionLoadedState(mInvoiceConditionModel:allData));
    },);
  }
}