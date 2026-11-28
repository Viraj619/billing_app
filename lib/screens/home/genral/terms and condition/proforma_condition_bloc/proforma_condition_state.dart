
import '../../../../../database/local/models/proforma_model.dart';

abstract class ProformaConditionState {}

class ProformaConditionInitialState extends ProformaConditionState{}
class ProformaConditionLoadingState extends ProformaConditionState{}
class ProformaConditionLoadedState extends ProformaConditionState{
  List<ProformaConditionModel> mProformaConditionModel;
  ProformaConditionLoadedState({required this.mProformaConditionModel});
}
class ProformaConditionErrorState extends ProformaConditionState{
  String error;
  ProformaConditionErrorState({required this.error});
}