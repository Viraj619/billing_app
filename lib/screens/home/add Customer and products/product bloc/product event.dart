import '../../../../database/local/models/product_model.dart';

abstract class ProductEvent{}

class AddProduct extends ProductEvent{
  ProductModel addProduct;
  AddProduct({required this.addProduct});
}

class UpdateProduct extends ProductEvent{
  ProductModel updateModel;
  int id;
  UpdateProduct({required this.updateModel,required this.id});
}

class DeleteProduct extends ProductEvent{
  int id;
  DeleteProduct({required this.id});
}

class FetchAllProduct extends ProductEvent{}