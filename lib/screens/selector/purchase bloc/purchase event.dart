import 'package:billing/database/local/models/purchase_model.dart';

abstract class PurchaseEvent{}

class AddPurchaseEvent extends PurchaseEvent{
  PurchaseModel addPurchase;
  AddPurchaseEvent({required this.addPurchase});
}
class FetchAllPurchase extends PurchaseEvent{}