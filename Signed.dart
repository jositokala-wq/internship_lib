import 'package:flutter/material.dart';

class Signed extends StatelessWidget {
  final String name;
  const Signed({super.key, required this.name,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Hey $name you have signed in')
      )
    );
  }
}

