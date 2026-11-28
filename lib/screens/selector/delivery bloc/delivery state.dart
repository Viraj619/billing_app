import 'package:billing/database/local/models/delivery_model.dart';

abstract class DeliveryState{}
class DeliveryInitiationState extends DeliveryState{}
class DeliveryLoadingState extends DeliveryState{}
class DeliveryLoadedState extends DeliveryState{
  List<DeliveryModel>mDeliveryModel;
  DeliveryLoadedState({required this.mDeliveryModel});
}
class DeliveryErrorState extends DeliveryState{
  String error;
  DeliveryErrorState({required this.error});
}