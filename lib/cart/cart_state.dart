import 'package:first_app/cart/products_model.dart';

abstract class CartState {
  List<ProductsModel> items;

  CartState(this.items);
}
class CartInit  extends CartState{
  CartInit():super([]);

}
class UpdateCartState extends CartState{
  List<ProductsModel> products;
  UpdateCartState(this.products):super(products);
}
