import 'package:billing/database/local/models/delivery_model.dart';

abstract class DeliveryEvent{}
class AddDeliveryEvent extends DeliveryEvent{
  DeliveryModel addDelivery;
  AddDeliveryEvent({required this.addDelivery});
}

class FetchDelivery extends DeliveryEvent{}