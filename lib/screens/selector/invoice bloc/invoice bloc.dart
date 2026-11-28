import 'package:billing/database/local/db_helper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'invoice event.dart';
import 'invoice state.dart';
class InvoiceBloc extends Bloc<InvoiceEvent, InvoiceState> {
  final DbHelper dbHelper;

  InvoiceBloc({required this.dbHelper}) : super(InvoiceIntiatationState()) {
    on<AddInvoiceEvent>((event, emit) async {
      emit(InvoiceLoadingState());

      final result = await dbHelper.addInvoice(newInvoice: event.addInvoice);

      switch (result) {
        case "success":
          final allInvoice = await dbHelper.fetchInvoiceData();
          emit(InvoiceLoadedState(mInvoiceModel: allInvoice));
          break;
        case "expired":
        case "limit_reached":
          emit(InvoiceErrorState(
            error: "Plan expired or limit reached. Please upgrade your plan.",
          ));
          break;

        case "no_user":
          emit(InvoiceErrorState(error: "User not found! Please login again."));
          break;

        default:
          emit(InvoiceErrorState(error: "Something went wrong while adding quotation."));
      }
    });
    /// Fetch quotation event
    on<FetchAllInvoice>((event, emit) async {
      final allInvoice= await dbHelper.fetchInvoiceData();
      emit(InvoiceLoadedState(mInvoiceModel:allInvoice));
    });
  }
}
