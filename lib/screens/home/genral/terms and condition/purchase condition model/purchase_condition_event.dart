import 'package:billing/database/local/models/purchase_model.dart';

abstract class PurchaseConditionEvent {}

class AddPurchaseCondition extends PurchaseConditionEvent{
  PurchaseConditionModel addPurchaseCondition;
  AddPurchaseCondition({required this.addPurchaseCondition});
}

class FetchPurchaseCondition extends PurchaseConditionEvent{}