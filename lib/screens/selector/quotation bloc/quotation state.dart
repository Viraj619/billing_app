import 'package:billing/database/local/models/quotation_model.dart';

abstract class QuotationState{}

class QuotationInitiatationState extends QuotationState{}
class QuotationLoadingState extends QuotationState{}
class QuotationLoadedState extends QuotationState{
  List<QuotationModel>mQuotationModel;
  QuotationLoadedState({required this.mQuotationModel});
}
class QuotationErrorState extends QuotationState{
  String error;
  QuotationErrorState({required this.error});
}