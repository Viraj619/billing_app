
import 'package:billing/database/local/models/delivery_model.dart';

abstract class DeliveryConditionEvent{}
class AddDeliveryCondition extends DeliveryConditionEvent{
  DeliveryConditionModel addDeliveryCondition;
  AddDeliveryCondition({required this.addDeliveryCondition});
}
class FetchDeliveryCondition extends DeliveryConditionEvent{}