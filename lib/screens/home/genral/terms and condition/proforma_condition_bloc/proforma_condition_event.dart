import 'package:billing/database/local/models/proforma_model.dart';

abstract class ProformaConditionEvent {}
class AddProformaCondition extends ProformaConditionEvent{
  ProformaConditionModel addProformaCondition;
  AddProformaCondition({required this.addProformaCondition});
}

class FetchProformaCondition extends ProformaConditionEvent{}