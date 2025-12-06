 import 'package:first_app/remote/products_model.dart';

abstract class ProductEvnts {}
class LoadProductEvnt extends ProductEvnts {}
class GetProductEvnt extends ProductEvnts {}
class LoadedProductEvnt extends ProductEvnts {
  final List<ProductsModel> list  ;
  LoadedProductEvnt(this.list);

}
class ErrorProductEvnt extends ProductEvnts {
  final String errorMessage  ;
  ErrorProductEvnt(this.errorMessage);

}
