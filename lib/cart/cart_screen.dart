import 'package:first_app/cart/cart_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cart_bloc.dart';
import 'cart_cubit.dart';
import 'cart_event.dart';
import 'products_model.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    CartBloc cartBloc = context.read<CartBloc>();
    CartCubit cartBloc2 = context.watch<CartCubit>();
    List<ProductsModel> products = [
      ProductsModel(id: "1", name: "Product 1", price: 10.0, quantity: 1),
      ProductsModel(id: "2", name: "Product 2", price: 20.0, quantity: 2),
      ProductsModel(id: "3", name: "Product 3", price: 30.0, quantity: 3),
      ProductsModel(id: "4", name: "Product 3", price: 30.0, quantity: 3),
      ProductsModel(id: "5", name: "Product 3", price: 30.0, quantity: 3),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Screen ${context.watch<CartBloc>().state.items.length}"),
        centerTitle: true,
        actions: [
          BlocConsumer<CartCubit ,CartState>(
            builder: (context ,_state) {
              return IconButton(onPressed: () {}, icon: Icon(Icons.shopping_cart));
            }, listener: (BuildContext context, CartState state) {  },
          ),
          IconButton(onPressed: () {}, icon: Icon(Icons.settings)),
        ],
      ),
      body: ListView.separated(
        separatorBuilder: (BuildContext context, int index) {
          return Container(height: 10);
        },
        itemCount: products.length,
        itemBuilder: (BuildContext con, int index) {
          return Card(

            margin: EdgeInsets.all(10),

            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Name: ${products[index].name}",
                        style: TextStyle(fontSize: 20),
                      ),
                      Text(
                        "Price: ${products[index].price}",
                        style: TextStyle(fontSize: 20),
                      ),
                      Text(
                        "Quantity: ${products[index].quantity}",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    IconButton(
                      onPressed: () {
                        cartBloc.add(AddItemEvent(products[index]));
                      },
                      icon: Icon(
                        Icons.add_circle,
                        color: Colors.green,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        cartBloc.add(RemoveItemEvent(products[index]));

                      },
                      icon: Icon(
                        Icons.remove_circle,
                        color: Colors.red,
                      ),
                    ),
                  ],
                )
              ],
            ),

          );
        },
      ),
    );
  }
}
