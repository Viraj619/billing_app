
import '../../../../database/local/models/product_model.dart';

abstract class ProductState{}
class InitiationState extends ProductState{}
class ProductLoadingState extends ProductState{}
class ProductLoadedState extends ProductState{
  List<ProductModel> mProductModel;
  ProductLoadedState({required this.mProductModel});
}
class ProductErrorState extends ProductState{
  String error;
  ProductErrorState({required this.error});
}