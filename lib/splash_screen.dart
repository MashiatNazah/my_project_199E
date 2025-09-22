import 'dart:async';
import 'package:healthquest/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget{
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), (){
     Navigator.pushReplacement(context, 
     MaterialPageRoute(builder: (context) => OnboardingScreen()
     ));
    });

  }

  @override
  Widget build(BuildContext context) {
   return Scaffold(
    body: Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomRight,
          colors: [
            Color.fromARGB(195, 76, 175, 79),
            Color.fromARGB(215, 255, 193, 7),
          ],
        )
      ),

       child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
         children: [
         Lottie.asset("assets/animation/DietList.json",
            height: 400,
            width: 400,
            ),
          
          SizedBox(height: 20,
          ),
          Text("HEALTHQUEST",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF212121)
          ),
          ),
       
           SizedBox(height: 10,
          ),
          Text("Your Personal Calorie Tracker",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.normal,
             color: Color(0xFF333333)
          ),
          ),
         SizedBox(height: 60,),
       
        
         ],
       ),
     ),
    

    );
   
  }
}