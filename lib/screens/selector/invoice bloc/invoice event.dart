import 'package:billing/database/local/models/invoice_model.dart';

abstract class InvoiceEvent{}

class AddInvoiceEvent extends InvoiceEvent{
  InvoiceModel addInvoice;
  AddInvoiceEvent({required this.addInvoice});
}

class FetchAllInvoice extends InvoiceEvent{}