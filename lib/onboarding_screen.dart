import 'package:healthquest/intro_screens/intro_page1.dart';
import 'package:healthquest/intro_screens/intro_page2.dart';
import 'package:healthquest/intro_screens/intro_page3.dart';
import 'package:healthquest/pages/loginpage.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController _controller = PageController();

  bool OnLastPage = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() {
                OnLastPage = (index==2);
              });
            },
        children: [
          IntroPage1(),
          IntroPage2(),
          IntroPage3()
        ],
      ),
      Container(
        alignment: Alignment(0, 0.75),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            GestureDetector(
             onTap: () {
                _controller.jumpToPage(2);
              },
              child: Text("Skip",)),


            SmoothPageIndicator(controller: _controller, count: 3,
            effect: WormEffect(
              activeDotColor: Color(0xFF4CAF50),
              dotColor:Color(0xFFFFC107),
            ),),


            OnLastPage
            ?
            GestureDetector(
              onTap:() {
             Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage(),)
             );
              },
              child: Text("Next",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
              ),
              ),
              )
              :  GestureDetector(
              onTap:() {
                _controller.nextPage(duration: Duration(milliseconds: 500), 
                curve: Curves.easeIn);
              },
              child: Text("Next",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
              ),
              ),
              ),
          ],
        ))
        ],
      )
    );
  }
}


