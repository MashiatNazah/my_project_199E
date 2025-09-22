import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
class IntroPage3 extends StatelessWidget {
  const IntroPage3({super.key});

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
            Lottie.asset("assets/animation/animation3.json",
            height: 400,
            width: 400,
            ),
             SizedBox(height: 10),
             Text("Count Every Bite", style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color:  const Color.fromARGB(205, 0, 0, 0)
            ),
            ),
        
            SizedBox(height: 8),
            Text("Log meals easily, know your nutrition.",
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