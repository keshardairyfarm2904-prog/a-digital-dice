import 'dart:math';

import 'package:flutter/material.dart';
import 'package:dice_icons/dice_icons.dart';

class DiceScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState(){
    return _DiceScreen();
  }
}

class _DiceScreen extends State<DiceScreen> {

  var diceImage = ["images/dice1.png", 
                    "images/dice2.png",
                    "images/dice3.png",
                    "images/dice4.png",
                    "images/dice5.png",
                    "images/dice6.png"];
  var showImage =  "images/dice6.png";

  var diceNumber = 6;

  void rollDice(){
    setState(() {
      int randomNumber = Random().nextInt(diceImage.length);
      showImage = diceImage[randomNumber];

      if(showImage=="images/dice1.png"){
        diceNumber = 1;
      }else if (showImage=="images/dice2.png"){
        diceNumber = 2;
      }else if (showImage=="images/dice3.png"){
        diceNumber = 3;
      }else if (showImage=="images/dice4.png"){
        diceNumber = 4;
      }else if (showImage == "images/dice5.png" ){
        diceNumber = 5;
      }else if(showImage=="images/dice6.png"){
        diceNumber = 6;
      }
    });
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
         GestureDetector(
          onTap: rollDice,
          child: Image.asset( showImage)
         ),
         const SizedBox(height: 30,),
        //  ElevatedButton(onPressed: (){}, child: Text("hello")),
          Text("rolled dice is : ${diceNumber} ",
          style: TextStyle(color: Colors.red,
          fontSize: 30,
          fontWeight: FontWeight.bold
          ),),
          
        ],
      ),
    );
  }
}