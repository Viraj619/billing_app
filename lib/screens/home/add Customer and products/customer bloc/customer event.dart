import '../../../../database/local/models/customerModel.dart';

abstract class CustomerEvent {}
class AddCustomerEvent extends CustomerEvent{
  CustomerModel addCustomer;
  AddCustomerEvent({required this.addCustomer});
}

class FetchAllCustomer extends CustomerEvent{}