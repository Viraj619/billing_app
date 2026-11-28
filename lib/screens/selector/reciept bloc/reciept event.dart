import 'package:billing/database/local/models/recipt_model.dart';
abstract class RecieptEvent{}
class AddRecieptEvent extends RecieptEvent{
  RecieptModel addReciept;
  AddRecieptEvent({required this.addReciept});
}

class FetchReciept extends RecieptEvent{}
