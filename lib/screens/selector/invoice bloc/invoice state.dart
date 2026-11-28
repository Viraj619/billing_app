import 'package:billing/database/local/models/invoice_model.dart';

abstract class InvoiceState{}
class InvoiceIntiatationState extends InvoiceState{}
class InvoiceLoadingState extends InvoiceState{}
class InvoiceLoadedState extends InvoiceState{
  List<InvoiceModel>mInvoiceModel;
  InvoiceLoadedState({required this.mInvoiceModel});
}
class InvoiceErrorState extends InvoiceState{
  String error;
  InvoiceErrorState({required this.error});
}