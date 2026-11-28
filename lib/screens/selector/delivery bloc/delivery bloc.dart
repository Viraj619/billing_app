import 'package:billing/database/local/db_helper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'delivery event.dart';
import 'delivery state.dart';
class DeliveryBloc extends Bloc<DeliveryEvent, DeliveryState> {
  final DbHelper dbHelper;

  DeliveryBloc({required this.dbHelper}) : super(DeliveryInitiationState()) {
    on<AddDeliveryEvent>((event, emit) async {
      emit(DeliveryLoadingState());

      final result = await dbHelper.addDelivery(newDelivery: event.addDelivery);

      switch (result) {
        case "success":
          final allDelivery = await dbHelper.fetchDeliveryData();
          emit(DeliveryLoadedState(mDeliveryModel: allDelivery));
          break;
        case "expired":
        case "limit_reached":
          emit(DeliveryErrorState(
            error: "Plan expired or limit reached. Please upgrade your plan.",
          ));
          break;
        case "no_user":
          emit(DeliveryErrorState(error: "User not found! Please login again."));
          break;

        default:
          emit(DeliveryErrorState(error: "Something went wrong while adding quotation."));
      }
    });
    /// Fetch quotation event
    on<FetchDelivery>((event, emit) async {
      final allDelivery= await dbHelper.fetchDeliveryData();
      emit(DeliveryLoadedState(mDeliveryModel:allDelivery));
    });
  }
}