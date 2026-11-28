import 'package:billing/database/local/models/proforma_model.dart';

abstract class ProformaEvent{}
class AddProformaEvent extends ProformaEvent{
  ProformaModel addProforma;
  AddProformaEvent({required this.addProforma});
}

class FetchProforma extends ProformaEvent{}