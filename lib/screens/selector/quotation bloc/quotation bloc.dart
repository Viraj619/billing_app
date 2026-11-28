import 'package:billing/screens/selector/quotation%20bloc/quotation%20event.dart';
import 'package:billing/screens/selector/quotation%20bloc/quotation%20state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../database/local/db_helper.dart';
class QuotationBloc extends Bloc<QuotationEvent, QuotationState> {
  final DbHelper dbHelper;

  QuotationBloc({required this.dbHelper}) : super(QuotationInitiatationState()) {
    /// Add quotation event
    on<AddQuotation>((event, emit) async {
      emit(QuotationLoadingState());

      final result = await dbHelper.addQuotation(newQuotation: event.addQuotation);

      switch (result) {
        case "success":
          final allQuotation = await dbHelper.fetchQuotationData();
          emit(QuotationLoadedState(mQuotationModel: allQuotation));
          break;

        case "expired":
        case "limit_reached":
          emit(QuotationErrorState(
            error: "Plan expired or limit reached. Please upgrade your plan.",
          ));
          break;

        case "no_user":
          emit(QuotationErrorState(error: "User not found! Please login again."));
          break;

        default:
          emit(QuotationErrorState(error: "Something went wrong while adding quotation."));
      }
    });

    /// Fetch quotation event
    on<FetchQuotation>((event, emit) async {
      final allQuotation = await dbHelper.fetchQuotationData();
      emit(QuotationLoadedState(mQuotationModel: allQuotation));
    });
  }
}



