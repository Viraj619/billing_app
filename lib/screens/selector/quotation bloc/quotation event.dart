import 'package:billing/database/local/models/quotation_model.dart';

abstract class QuotationEvent{}
class AddQuotation extends QuotationEvent{
  QuotationModel addQuotation;
  AddQuotation({required this.addQuotation});
}
class FetchQuotation extends QuotationEvent{}