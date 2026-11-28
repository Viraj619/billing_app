

import 'package:billing/database/local/models/customerModel.dart';

abstract class CustomerState{}
class  InitiationState extends CustomerState{}
class CustomerLoadingState extends CustomerState{}
class CustomerLoadedState extends CustomerState{
  List<CustomerModel> mCustomerModel;
  CustomerLoadedState({required this.mCustomerModel});
}
class CustomerErrorState extends CustomerState{
  String error;
  CustomerErrorState({required this.error});
}
