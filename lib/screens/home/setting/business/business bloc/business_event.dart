
import '../../../../../database/local/models/business_model.dart';

abstract class BusinessEvent{}

class AddBusinessEvent extends BusinessEvent{
  BusinessModel addBusiness;
  AddBusinessEvent({required this.addBusiness});
}

class UpdateBusiness extends BusinessEvent{
  BusinessModel updateBussiness;
  int id;
  UpdateBusiness({required this.updateBussiness,required this.id});
}

class FetchAllBusiness extends BusinessEvent{}