import 'package:first_app/home_screen.dart';
import 'package:flutter/material.dart';

class NextScreen extends StatefulWidget {
  final String id ;
  const NextScreen({super.key , required this.id });

  @override
  State<NextScreen> createState() => _NextScreenState();
}

class _NextScreenState extends State<NextScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

      ),
      body: Center(
        child: Column(
          children: [
            Text("Onboard View${widget.id}", style: TextStyle(fontSize: 50)),
            ElevatedButton(
              onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_){
                 return HomeScreen();
              }));
              },
              child: Text("Get Home"),
            ),
          ],
        ),
      ),
    );
  }
}
