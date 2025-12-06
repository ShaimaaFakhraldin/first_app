import 'package:first_app/remote/bloc/product_bloc.dart';
import 'package:first_app/remote/product_list.dart';
import 'package:first_app/remote/product_list_with_bloc.dart';
import 'package:first_app/splash.dart';
import 'package:first_app/them/bloc/them_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc_exmple/bloc/bloc_manger.dart';
import 'bloc_exmple/login_screen.dart';
import 'cart/cart_bloc.dart';
import 'cart/cart_cubit.dart';
import 'cart/cart_screen.dart';
import 'lacal_data_base/sql_database_manger.dart';
import 'onboard_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SqlDatabaseManger.initDatabase();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers: [

      BlocProvider(create: (context) => BlocManger()),
      BlocProvider(create: (context) => ThemBloc()),
      BlocProvider(create: (context) => CartBloc()),
      BlocProvider(create: (context) => CartCubit()),
      BlocProvider(create: (context) => ProductBloc()),
    ],
      child: MaterialApp(
        title: 'Flutter Demo',
        routes:{
          '/example2': (context) => const Example2(),
        } ,
          onGenerateRoute: (RouteSettings settings) {
        switch(settings.name){
          case '/next':
            String arge =   settings.arguments as String ;
            return  MaterialPageRoute(
              builder: (_) {
                return NextScreen(id: arge,);
              },
            );
          default:
                return  MaterialPageRoute(
              builder: (_) {
                return Home();
              },
            );
        }

          },
        theme: ThemeData(
          colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        ),
        home: ProductListWithBloc()
      ),
    );
  }
}

class Example extends StatelessWidget {
  const Example({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Hello, Flutter!iiii'),
      ),

    );

  }
}

class Example2 extends StatefulWidget {
  const Example2({super.key});


  @override
  State<Example2> createState() => _Example2State();
}

class _Example2State extends State<Example2> {
  @override
  void initState() {
    super.initState();
  }
  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
  }
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
