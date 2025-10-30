import 'package:flutter/material.dart';
import 'package:roll_dice/dice_roller.dart';



var startAlignment = Alignment.topLeft;
var endAlignment = Alignment.bottomRight;

class GradientContainer extends StatelessWidget {
 const GradientContainer(this.color1, this.color2, {super.key});


  const GradientContainer.purple({super.key}) 
  : color1 = Colors.purple, 
    color2 = Colors.black;

  final Color color1;
  final Color color2;

  @override
  Widget build (context) {
    startAlignment = Alignment.topLeft;
    endAlignment = Alignment.bottomRight;
    return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                color1,
                color2,
              ],
              begin: startAlignment,
              end:endAlignment,
            ),
          ),
          child: Center(
            child: DiceRoller()
          ),
        );
  }
}