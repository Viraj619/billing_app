import 'package:billing/screens/selector/purchase%20bloc/purchase%20event.dart';
import 'package:billing/screens/selector/purchase%20bloc/purchase%20state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../database/local/db_helper.dart';
class PurchaseBloc extends Bloc<PurchaseEvent, PurchaseState> {
  final DbHelper dbHelper;

  PurchaseBloc({required this.dbHelper}) : super(PurchaseInitiationState()) {
    on<AddPurchaseEvent>((event, emit) async {
      emit(PurchaseLoadingState());

      final result = await dbHelper.addPurchase(newPurchase: event.addPurchase);

      switch (result) {
        case "success":
          final allPurchase = await dbHelper.fetchPurchaseData();
          emit(PurchaseLoadedState(mPurchaseModel: allPurchase));
          break;
        case "expired":
        case "limit_reached":
          emit(PurchaseErrorState(
            error: "Plan expired or limit reached. Please upgrade your plan.",
          ));
          break;

        case "no_user":
          emit(PurchaseErrorState(error: "User not found! Please login again."));
          break;

        default:
          emit(PurchaseErrorState(error: "Something went wrong while adding quotation."));
      }
    });
    /// Fetch quotation event
    on<FetchAllPurchase>((event, emit) async {
      final allPurchase= await dbHelper.fetchPurchaseData();
      emit(PurchaseLoadedState(mPurchaseModel:allPurchase));
    });
  }
}
