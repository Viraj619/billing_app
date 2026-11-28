import 'package:billing/database/local/models/quotation_model.dart';

abstract class QuotationConditionEvent{}

class AddQuotationConditionEvent extends QuotationConditionEvent{
  QuotationConditionModel addQuotationConditionModel;
  AddQuotationConditionEvent ({required this.addQuotationConditionModel});
}

class FetchQuotationConditionEvent extends QuotationConditionEvent{}

