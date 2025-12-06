import 'package:first_app/remote/bloc/product_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/product_evnts.dart';
import 'bloc/product_state.dart';

class ProductListWithBloc extends StatelessWidget {
  const ProductListWithBloc({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<ProductBloc>().add(GetProductEvnt());
    return BlocConsumer<ProductBloc, ProductState>(
        builder: (con, state) {
           switch (state){
             case ProductLoadingState():

           return Scaffold(
                 appBar: AppBar(
                   title: Text('Product List with Bloc'),
                   centerTitle: true,
                   actions: [IconButton(onPressed: () {
                     context.read<ProductBloc>().add(GetProductEvnt());
                   }, icon: Icon(Icons.refresh))],
                 ),
                 body: Center(child: CircularProgressIndicator(),),
               );
              case ProductLoadedState():
                 return Scaffold(
                    appBar: AppBar(
                      title: Text('Product List with Bloc loaded'),
                      centerTitle: true,
                      actions: [IconButton(onPressed: () {
                        print("loaded_shaimaaa");
                        context.read<ProductBloc>().add(GetProductEvnt());
                      }, icon: Icon(Icons.refresh))],
                    ),
                     body: ListView.builder(
                       itemCount: state.productsList.length,
                       itemBuilder: (context, index) {
                       final product =state.productsList[index];
                       return ListTile(
                         title: Text(product.title
                         , maxLines: 3,),
                         subtitle: Text('\$${product.price}'),
                       );
                     },
                 ));

             default :
                return Scaffold(
                  appBar: AppBar(
                    title: Text('Product List with Bloc no thing'),
                    centerTitle: true,
                    actions: [IconButton(onPressed: () {
                      context.read<ProductBloc>().add(GetProductEvnt());
                    }, icon: Icon(Icons.refresh))],
                  ),

                );
           }

        }, listener: (context, state) {});
  }
}
