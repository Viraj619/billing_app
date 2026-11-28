
import '../../../../../database/local/models/delivery_model.dart';

abstract class DeliveryConditionState {}

class DeliveryConditionInitialState extends DeliveryConditionState{}

class DeliveryConditionLoadingState extends DeliveryConditionState{}
class DeliveryConditionLoadedState extends DeliveryConditionState{
  List<DeliveryConditionModel> mDeliveryConditionModel;
  DeliveryConditionLoadedState({required this.mDeliveryConditionModel});
}
class DeliveryConditionErrorState extends DeliveryConditionState{
  String error;
  DeliveryConditionErrorState({required this.error});
}