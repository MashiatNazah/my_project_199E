import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {

int totalCalories = 0;
  int calorieGoal = 2000;

  @override
  void initState() {
    super.initState();
    fetchCalories();
  }

  Future<void> fetchCalories() async {
    try {
      final supabase = Supabase.instance.client;
      final user = supabase.auth.currentUser;

      if (user == null) return; 

      final response = await supabase
          .from('meals')
          .select('calories')
          .eq('uid', user.id); 

      int sum = 0;
      for (var row in response) {
        sum += row['calories'] as int;
      }
       setState(() {
        totalCalories = sum;
      });
    } catch (e) {
      print("Error fetching calories: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "image/image.png",
              fit: BoxFit.fill),
          ),
          Positioned(
            top: 90,
            left: 0,
            right: 0,
            child: Text(
              "HEALTHQUEST",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.green,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Center(
            child: Column(
              children: [
                Expanded(flex: 1, child: SizedBox(height: 30)),
                Expanded(
                  flex: 4,
                  child: Container(
                     width: double.infinity,
                        decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                        ),
                       ),
                      padding: EdgeInsets.all(30),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 400,
                            width: double.infinity,
                            child: Card(
                              color: Colors.white,
                              elevation: 5,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                               child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                  children: [
                                   Align(
                                        alignment: Alignment.center,
                                          child: Column(
                                            children: [
                                              
                                              Padding(
                                                padding: const EdgeInsets.all(16.0),
                                                child: Text("Total Calories",                                             
                                                style: TextStyle(
                                                color: Colors.green,
                                                fontSize: 26,
                                                fontWeight: FontWeight.w600,
                                                ),
                                                 ),
                                              ),
                                               SizedBox(height: 10),
                                               Text("$totalCalories", style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 40,
                                                color: const Color.fromARGB(194, 76, 175, 79),
                                               ),)
                                            ],
                                          ),
                                       ),
                                       SizedBox(height: 40),
                                       Card(
                                        color: Colors.white,
                                        elevation: 7,
                                        shadowColor: Colors.green,
                                       borderOnForeground: true,
                                        
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                          side: BorderSide(
                                            color: Colors.green,
                                            width: 1,
                                          )
                                        ),
                                        child: SizedBox(
                                          height: 100,
                                          width: double.infinity,
                                          child: Padding(
                                            padding: const EdgeInsets.all(16.0),
                                            child: Align(
                                              alignment: Alignment.bottomCenter,
                                              child: LinearPercentIndicator(
                                                animation: true,
                                                animationDuration: 1000,
                                                lineHeight: 12,
                                                percent: (totalCalories/calorieGoal).clamp(0.0, 1.0),
                                                progressColor: Colors.green,
                                                backgroundColor: Colors.green.shade100,
                                                barRadius: Radius.circular(12),
                                               
                                              ),
                                            ),
                                          ),
                                          
                                        ),
                                        
                                    
                                       ),
                                       Padding(
                                         padding: const EdgeInsets.all(12.0),
                                         child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text("0", style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blueGrey,
                                            ),),
                                            Text("$calorieGoal", style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blueGrey,
                                            ),),
                                          ],
                                         ),
                                       )
                                      ]
                                    )
                                ),
                                
                             ),
                          ),
                        ],
                      ),
                ),
             ),
              ]
            ),
          )
        ],
      ),
    );
  }
}
