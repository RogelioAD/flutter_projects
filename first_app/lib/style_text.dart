import 'package:flutter/material.dart';

class StyleText extends StatelessWidget {
  const StyleText(this.text, {super.key}); //argument postion means optional argument as text may not be needed on screen. we can now use const because we ensured the text variable doesnt change in our widget

  final String text; //we don't plan on changing this ever after

  @override
  Widget build(context) {
    return Text(text, style: TextStyle(color: Colors.white, fontSize: 28));
  }
}
