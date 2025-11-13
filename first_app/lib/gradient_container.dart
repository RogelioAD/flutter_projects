import 'package:first_app/dice_roller.dart';
import 'package:flutter/material.dart';

//var startAlignment = Alignment.topLeft; you can use var to change the variable later in project
//final startAlignment = Alignment.topLeft; makes sure you cant chaneg variable ever. Better for group work so no one accidently changes it
const startAlignment = Alignment
    .topLeft; //similar to final cant reassign, const means its locked in at time the code is compiled this would be 6th line
const endAlignment = Alignment.bottomRight;

class GradientContainer extends StatelessWidget {
  //StatelessWidget is from the flutter import GradientContainer is custom class
  const GradientContainer(
    this.color, {
    super.key,
  }); //key to give to StatelessWidget. Position argument with required is a needed argument

  final List<Color> color;


  @override //removes the method expected by StatelessWidget
  Widget build(context) {
    // the thing in front of your function is your returned value type
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: color,
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(
        child: DiceRoller()
      ),
    );
  }
}
