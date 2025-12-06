import 'package:first_app/remote/products_model.dart';

abstract class ProductState {}
class ProductInitialState extends ProductState {}
class ProductLoadingState extends ProductState {}
class ProductLoadedState extends ProductState {
  final List<ProductsModel> productsList;

  ProductLoadedState(this.productsList);
}
class ProductErrorState extends ProductState {
  final String errorMessage;

  ProductErrorState(this.errorMessage);
}
