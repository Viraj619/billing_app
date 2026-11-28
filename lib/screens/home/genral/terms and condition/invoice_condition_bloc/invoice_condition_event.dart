import 'package:billing/database/local/models/invoice_model.dart';

abstract class InvoiceConditionEvent {}

class AddInvoiceCondition extends InvoiceConditionEvent{
  InvoiceConditionModel addInvoiceCondition;
  AddInvoiceCondition({required this.addInvoiceCondition});
}

class FetchInvoiceCondition extends InvoiceConditionEvent{}