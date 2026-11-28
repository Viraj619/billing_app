import 'package:billing/screens/selector/proforma%20bloc/proforma%20event.dart';
import 'package:billing/screens/selector/proforma%20bloc/proforma%20state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../database/local/db_helper.dart';
class ProformaBloc extends Bloc<ProformaEvent, ProformaState> {
  final DbHelper dbHelper;

  ProformaBloc({required this.dbHelper}) : super(ProformaInitiationState()) {
    on<AddProformaEvent>((event, emit) async {
      emit(ProformaLoadingState());

      final result = await dbHelper.addProforma(newProforma: event.addProforma);

      switch (result) {
        case "success":
          final allProforma = await dbHelper.fetchProformaData();
          emit(ProformaLoadedState(mProformaModel: allProforma));
          break;
        case "expired":
        case "limit_reached":
          emit(ProformaErrorState(
            error: "Plan expired or limit reached. Please upgrade your plan.",
          ));
          break;

        case "no_user":
          emit(ProformaErrorState(error: "User not found! Please login again."));
          break;

        default:
          emit(ProformaErrorState(error: "Something went wrong while adding quotation."));
      }
    });

    /// Fetch quotation event
    on<FetchProforma>((event, emit) async {
      final allProforma= await dbHelper.fetchProformaData();
      emit(ProformaLoadedState(mProformaModel:allProforma));
    });
  }
}