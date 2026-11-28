
import 'package:billing/database/local/models/proforma_model.dart';

abstract class ProformaState{}
class ProformaInitiationState extends ProformaState{}
class ProformaLoadingState extends ProformaState{}
class ProformaLoadedState extends ProformaState{
  List<ProformaModel>mProformaModel;
  ProformaLoadedState({required this.mProformaModel});
}
class ProformaErrorState extends ProformaState{
  String error;
  ProformaErrorState({required this.error});
}