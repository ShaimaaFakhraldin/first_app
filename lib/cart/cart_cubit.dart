import 'package:first_app/cart/products_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cart_state.dart';

class CartCubit  extends Cubit<CartState>{
  CartCubit():super(CartInit());
  void addToCart(ProductsModel productsModel){
    state.items.add(productsModel);
    emit(UpdateCartState(state.items));
  }
  void removeFromCart(ProductsModel productsModel){
    state.items.removeWhere((item) => item.id == productsModel.id);
    emit(UpdateCartState(state.items));
  }
}
