import 'package:billing/database/local/models/recipt_model.dart';

abstract class RecieptState{}
class RecieptInitiationState extends RecieptState{}
class RecieptLoadingState extends RecieptState{}
class RecieptLoadedState extends RecieptState{
  List<RecieptModel>mRecieptModel;
  RecieptLoadedState({required this.mRecieptModel});
}
class RecieptErrorState extends RecieptState{
  String error;
  RecieptErrorState({required this.error});
}