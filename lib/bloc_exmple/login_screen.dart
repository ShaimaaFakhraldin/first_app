import 'package:first_app/bloc_exmple/bloc/bloc_state_example.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/bloc_example_event.dart';
import 'bloc/bloc_manger.dart';

// BlocListener
// MultiBlocListener
// BlocBuilder
// BlocConsumer
// BlocSelector
///---------------------
// BlocProvider
// MultiBlocProvider


class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return body(context);
  }

  Widget body(BuildContext context) {
    BlocManger blocManger = context.read<BlocManger>();

    TextEditingController controller = TextEditingController();
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Text('Login Screen', style: TextStyle(fontSize: 30))),
          SizedBox(height: 20),
          TextField(controller: controller),
          SizedBox(height: 20),
          BlocConsumer<BlocManger ,BlocStateExample>(
            listener:  (context ,stateHre){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(stateHre.message ?? "no message"),
                ),
              );
            },
            builder: (context  ,state) {
              return ElevatedButton(
                onPressed: () {
                  blocManger.add(
                    BlocExampleGetMessageEvent(message: controller.text),
                  );
                },
                child: Text("save ${state.message}" ,style: TextStyle(fontSize: 30),),
              );
            }
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(blocManger.state.message ?? "no message"),
                ),
              );
            },
            child: Text("read"),
          ),
        ],
      ),
    );
  }
}
