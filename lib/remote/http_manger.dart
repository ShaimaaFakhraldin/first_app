import 'dart:convert';

import 'package:first_app/remote/products_model.dart';

import 'package:http/http.dart';

class HttpManger {
  static String baseUrl = 'https://fakestoreapi.com';
  static String productsEndPoint = '/products';

  // get
  //    headers
  static Future<List<ProductsModel>> getAllProducts() async {
    List<ProductsModel> list = [];

    Response response = await get(
      Uri.parse(baseUrl + productsEndPoint),
      headers: {},
    );
    if (response.statusCode == 200) {
      print(response.body);
      List data = jsonDecode(response.body) as List;
      data.forEach((element) {
        list.add(ProductsModel.fromJson(element));
      });
      print(data);
    }
    return list;
  }

  void UpdateProduct(int id) async {
    Response response = await put(
      Uri.parse(baseUrl + productsEndPoint + '/$id'),
      headers: {},
    );
  }
}
