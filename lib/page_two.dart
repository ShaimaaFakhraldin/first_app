import 'package:flutter/material.dart';

class PageTwo  extends StatelessWidget {
  const PageTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return  Center(
      child: Text(
        "This is Page Two ",
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}
