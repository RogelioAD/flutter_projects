import 'package:flutter/material.dart';
import 'dart:math';

final randomizer = Random();


class DiceRoller extends StatefulWidget {
const DiceRoller({super.key});

  @override
  State<DiceRoller> createState(){
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller> {
  var currentDiceRoll = 2;


  void rollDice() {
    setState((){
      currentDiceRoll = randomizer.nextInt(6) + 1; //1-6 but never 0;
    });
    
  }

  @override
  Widget build(context){
    return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/dice-$currentDiceRoll.png', width: 200),
            const SizedBox(height: 20),
            TextButton(
              onPressed: rollDice,
              style: TextButton.styleFrom(
                // padding: EdgeInsets.only(top: 20),
                foregroundColor: Colors.white,
                textStyle: const TextStyle(fontSize: 28),
              ),
              child: Text('Roll Dice'),
            ), //() {} an anonymus function used there and no where else no name or you can use a defined method
          ],
        );
  }
}