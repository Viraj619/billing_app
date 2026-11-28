import '../../../../../database/local/models/invoice_model.dart';

abstract class InvoiceConditionState{}

class InvoiceConditionInitialState extends InvoiceConditionState{}

class InvoiceConditionLoadingState extends InvoiceConditionState{}
class InvoiceConditionLoadedState extends InvoiceConditionState{
  List<InvoiceConditionModel> mInvoiceConditionModel;
  InvoiceConditionLoadedState({required this.mInvoiceConditionModel});
}
class InvoiceConditionErrorState extends InvoiceConditionState{
  String error;
  InvoiceConditionErrorState({required this.error});
}
