
import '../../../../../database/local/models/business_model.dart';

abstract class BusinessState{}
class BusinessIntiatationState extends BusinessState{}
class BusinessLoadingState extends BusinessState{}
class BusinessLoadedState extends BusinessState{
  List<BusinessModel>mBusinessModel;
  BusinessLoadedState({required this.mBusinessModel});
}
class BusinessErrorState extends BusinessState{
  String error;
  BusinessErrorState({required this.error});
}