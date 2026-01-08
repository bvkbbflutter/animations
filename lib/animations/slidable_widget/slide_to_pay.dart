/*
  plugin:
    - slide_to_act
 */

import 'package:flutter/material.dart';
import 'package:slide_to_act/slide_to_act.dart';

class SlideToPay extends StatefulWidget {
  const SlideToPay({super.key});

  @override
  State<SlideToPay> createState() => _SlideToPayState();
}

class _SlideToPayState extends State<SlideToPay> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Slide to Pay"),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SlideAction(
            text: "Slide to Pay",
            // textStyle: TextStyle(

            // ),
            borderRadius: 15,
            elevation: 0,
            innerColor: Colors.white,
            outerColor: Colors.deepPurple,
            sliderButtonIcon: Icon(Icons.lock, color: Colors.deepPurple,),
            sliderRotate: false,
            
            onSubmit: (){
              print("Payment successfully");
            },
          ),
        ),
      ),
    );
  }
}