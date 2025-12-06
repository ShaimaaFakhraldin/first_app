import 'package:first_app/cart/products_model.dart';

abstract class CartEvent {}
class AddItemEvent extends CartEvent {
  final ProductsModel productsModel;
  AddItemEvent(this.productsModel);
}
class RemoveItemEvent extends CartEvent {
  final ProductsModel productsModel;
  RemoveItemEvent(this.productsModel);
}
class ClearCartEvent extends CartEvent {
  final List<ProductsModel> productsModelList;
  ClearCartEvent(this.productsModelList);
}
