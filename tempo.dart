import 'package:flutter/material.dart';

class Josi extends StatelessWidget {
  const Josi({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width:250,
      child: TextField(
        decoration: InputDecoration(
          labelText: 'Enter shi',
        ),
      ),
    );
  }
}
