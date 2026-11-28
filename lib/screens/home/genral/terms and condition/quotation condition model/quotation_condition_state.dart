import '../../../../../database/local/models/quotation_model.dart';

abstract class QuotationConditionState{}

class QuotationConditionInitiationState extends QuotationConditionState{}

class QuotationConditionLoadingState extends QuotationConditionState{}

class QuotationConditionLoadedState extends QuotationConditionState{
  List<QuotationConditionModel>mQuotationConditionModel;
  QuotationConditionLoadedState({required this.mQuotationConditionModel});
}
class QuotationConditionError extends QuotationConditionState{
  String error;
  QuotationConditionError({required this.error});
}
