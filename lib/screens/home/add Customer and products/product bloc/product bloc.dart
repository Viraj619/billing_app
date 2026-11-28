import 'package:billing/screens/home/add%20Customer%20and%20products/product%20bloc/product%20event.dart';
import 'package:billing/screens/home/add%20Customer%20and%20products/product%20bloc/product%20state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../database/local/db_helper.dart';

class ProductBloc extends Bloc<ProductEvent,ProductState>{
  DbHelper dbHelper;
  ProductBloc({required this.dbHelper}):super(InitiationState()){
    /// add
    on<AddProduct>((event, emit)async{
      emit(ProductLoadingState());
      bool check = await dbHelper.addProduct(newAddProduct:event.addProduct);
      if(check){
        var allProduct = await dbHelper.fetchProductData();
        emit(ProductLoadedState(mProductModel: allProduct));
      }
      else{
        emit(ProductErrorState(error: "Not Added!!!"));
      }
    },);
    /// update
    on<UpdateProduct>((event, emit)async{
      emit(ProductLoadingState());
      bool check= await dbHelper.upDataProduct(updateProduct:event.updateModel, id: event.id);
      if(check){
        var allUpdatedProduct = await dbHelper.fetchProductData();
        emit(ProductLoadedState(mProductModel: allUpdatedProduct));
      }else{
        emit(ProductErrorState(error:"Not Updated!!"));
      }
    },);
    /// fetch all products
    on<FetchAllProduct>((event, emit)async{
      var  allProduct= await dbHelper.fetchProductData();
      emit(ProductLoadedState(mProductModel: allProduct));
    },);
  }
}