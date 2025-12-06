import 'package:first_app/remote/products_model.dart';
import 'package:flutter/material.dart';

import 'http_manger.dart';

class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product List'),
        centerTitle: true,
        actions: [IconButton(onPressed: ()async {
       await   HttpManger.getAllProducts();
      setState(() {

      });
        }, icon: Icon(Icons.refresh))],
      ),
      body: FutureBuilder<List<ProductsModel>>(
        future: HttpManger.getAllProducts(),
        builder:
            (
              BuildContext context,
              AsyncSnapshot<List<ProductsModel>> snapshot,
            ) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (snapshot.hasData) {
                List<ProductsModel>? products = snapshot.data;
                return ListView.builder(
                  itemCount: products!.length,
                  itemBuilder: (BuildContext context, int index) {
                    return ListTile(
                      title: Text(products[index].title),
                      subtitle: Text('\$${products[index].price}'),
                    );
                  },
                );
              } else {
                return Center(child: Text('No data found'));
              }
            },
      ),
    );
  }
}
