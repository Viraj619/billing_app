import 'package:billing/database/local/models/purchase_model.dart';

abstract class PurchaseState{}

class PurchaseInitiationState extends PurchaseState{}
class PurchaseLoadingState extends PurchaseState{}
class PurchaseLoadedState extends PurchaseState{
  List<PurchaseModel>mPurchaseModel;
  PurchaseLoadedState({required this.mPurchaseModel});
}
class PurchaseErrorState extends PurchaseState{
  String error;
  PurchaseErrorState({required this.error});
}