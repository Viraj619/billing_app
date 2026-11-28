import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../database/local/db_helper.dart';
import 'business_event.dart';
import 'business_state.dart';

class BusinessBloc extends Bloc<BusinessEvent,BusinessState>{
  DbHelper dbHelper;
  BusinessBloc({required this.dbHelper}):super(BusinessIntiatationState()){
   /// add business
    on<AddBusinessEvent>((event, emit)async{
      emit(BusinessLoadingState());
      bool check=await dbHelper.addBusiness(newAddBusiness:event.addBusiness);
      if(check){
        var allBusiness= await dbHelper.fetchBusinessData();
        emit(BusinessLoadedState(mBusinessModel: allBusiness));
      }else{
        emit(BusinessErrorState(error:"Not added !!"));
      }
    },);
    /// update business
    on<UpdateBusiness>((event, emit)async{
      emit(BusinessIntiatationState());
      bool check = await dbHelper.upDataBussiness(updatedBusiness:event.updateBussiness, id:event.id);

       if(check){
         var allUpdated = await dbHelper.fetchBusinessData();
         emit(BusinessLoadedState(mBusinessModel: allUpdated));
       }else{
         emit(BusinessErrorState(error:"Business Not Updated!!"));
       }
    },);
    /// fetch invoice
    on<FetchAllBusiness>((event, emit)async{
      var allBusiness = await dbHelper.fetchBusinessData();
      emit(BusinessLoadedState(mBusinessModel:allBusiness));
    },);
  }
}