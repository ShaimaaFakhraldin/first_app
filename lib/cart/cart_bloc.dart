import 'package:first_app/cart/cart_event.dart';
import 'package:first_app/cart/cart_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartInit()) {
    on<AddItemEvent>((event, emit) {
      state.items.add(event.productsModel);
      emit(UpdateCartState(state.items));
    });
    on<RemoveItemEvent>((event, emit) {
      state.items.removeWhere((item) => item.id == event.productsModel.id);
      print(state.items);
      emit(UpdateCartState(state.items));
    });
    on<ClearCartEvent>((event, emit) {
      emit(UpdateCartState([]));
    });
  }
}
