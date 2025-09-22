import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
class IntroPage1 extends StatelessWidget {
  const IntroPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
     height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomRight,
          colors: [
            Color.fromARGB(147, 76, 175, 79),
            Color.fromARGB(129, 255, 193, 7),
          ],
        )
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset("assets/animation/animation1.json",
            height: 400,
            width: 400,
            ),
             SizedBox(height: 10),
             Text("Veggies on the Move!", style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color:  const Color.fromARGB(205, 0, 0, 0)
            ),
            ),
        
            SizedBox(height: 8),
            Text("Healthy eating, made fun.",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.normal,
              color:  const Color.fromARGB(133, 0, 0, 0),
            ),)
          ],
        ),
      ),
     
    );
  }
}