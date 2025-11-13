import 'package:flutter/material.dart';
import 'package:first_app/gradient_container.dart';

void main() {
  //main runs automatically. 'void' to create function.
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: GradientContainer([
          Colors.deepOrange,
          Color.fromARGB(255, 219, 67, 20),
          Color.fromARGB(255, 153, 42, 8),
        ]),
      ),
    ),
  ); //const helps optimize runtime performance. Reuses object instead of ceraeting another object thats the same in memory
}
