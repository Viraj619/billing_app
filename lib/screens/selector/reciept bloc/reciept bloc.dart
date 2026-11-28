import 'package:billing/screens/selector/reciept%20bloc/reciept%20event.dart';
import 'package:billing/screens/selector/reciept%20bloc/reciept%20state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../database/local/db_helper.dart';
class RecieptBloc extends Bloc<RecieptEvent, RecieptState> {
  final DbHelper dbHelper;
  RecieptBloc({required this.dbHelper}) : super(RecieptInitiationState()) {
    on<AddRecieptEvent>((event, emit) async {
      emit(RecieptLoadingState());

      final result = await dbHelper.addReceipt(newReceipt: event.addReciept);

      switch (result) {
        case "success":
          final allReciept = await dbHelper.fetchReceiptData();
          emit(RecieptLoadedState(mRecieptModel: allReciept));
          break;
        case "expired":
        case "limit_reached":
          emit(RecieptErrorState(
            error: "Plan expired or limit reached. Please upgrade your plan.",
          ));
          break;

        case "no_user":
          emit(RecieptErrorState(error: "User not found! Please login again."));
          break;

        default:
          emit(RecieptErrorState(error: "Something went wrong while adding quotation."));
      }
    });

    /// Fetch quotation event
    on<FetchReciept>((event, emit) async {
      final allReceipt = await dbHelper.fetchReceiptData();
      emit(RecieptLoadedState(mRecieptModel: allReceipt));
    });
  }
}


