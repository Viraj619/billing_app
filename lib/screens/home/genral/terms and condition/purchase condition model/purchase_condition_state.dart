
import '../../../../../database/local/models/purchase_model.dart';

abstract class PurchaseConditionState {}

class PurchaseConditionInitialState extends PurchaseConditionState{}

class PurchaseConditionLoadingState extends PurchaseConditionState{}
class PurchaseConditionLoadedState extends PurchaseConditionState{
  List<PurchaseConditionModel> mPurchaseConditionModel;
  PurchaseConditionLoadedState({required this.mPurchaseConditionModel});
}
class PurchaseConditionErrorState extends PurchaseConditionState{
  String error;
  PurchaseConditionErrorState({required this.error});
}