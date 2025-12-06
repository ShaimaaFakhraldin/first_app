import 'package:first_app/remote/bloc/product_evnts.dart';
import 'package:first_app/remote/bloc/product_state.dart';
import 'package:first_app/remote/products_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../http_manger.dart' show HttpManger;

class ProductBloc extends Bloc<ProductEvnts  ,ProductState> {
  ProductBloc():super (ProductInitialState()){

    on<LoadProductEvnt>((event, emit) {
      emit(ProductLoadingState());
    });
    on<GetProductEvnt>((event, emit) async{
      emit(ProductLoadingState());
      Future.delayed(Duration(seconds: 5)).then((_)async {
        List<ProductsModel>  list  =await HttpManger.getAllProducts();
        add(LoadedProductEvnt(list));
      });

    });
    on<LoadedProductEvnt>((event, emit) {
      emit(ProductLoadedState(event.list));
    });
    on<ErrorProductEvnt>((event, emit) {
      emit(ProductErrorState(event.errorMessage));
    });
  }

}
