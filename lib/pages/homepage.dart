import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:healthquest/auth/auth_service.dart';
import 'package:healthquest/database/meal_db.dart';
import 'package:healthquest/pages/profile_page.dart';
import 'package:healthquest/pages/progress_page.dart';
import 'package:intl/intl.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

final MealDatabase mealDB = MealDatabase();
final _calorieController = TextEditingController();
final authService = AuthService();


  int _selectedIndex = 0;
  
  void _navigateBottomBar(int index){
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _pages = [
  
    ProgressPage(),
    ProfilePage(),
  ];
  String getFormattedDate() {
    final now = DateTime.now();
    final formatter = DateFormat('MMMM d, yyyy');
    return formatter.format(now);
  }
    void addCalories(String meal){
      showDialog(context: context,
       builder: (context) => AlertDialog(
        title: Text("Enter calories for $meal", style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: Colors.blueGrey,
        ),
        ),
        content: TextField(
          controller: _calorieController,
          cursorColor: Colors.green,
          decoration: InputDecoration(
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: Colors.blueGrey,
              )
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: Colors.green,
              )
            )
          ),

        ),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
            _calorieController.clear();
          },
           child: Text("Cancel",
           style:  TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.green,
           ),
           ),
           ),
           TextButton(onPressed: () async{
           try{
            await mealDB.addMeal(meal, int.tryParse(_calorieController.text) ?? 0);
             setState(() {
               Navigator.pop(context);
             });
             _calorieController.clear();

            if(mounted){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Calories added successfully!"),
                ),
                );
            }
           } catch(e){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Error: $e"),
              ),
              );

           }
          },
           child: Text("Save",
           style:  TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.green,
            
           ),
           ),
           ),
        ],
       )
       );
    }

    void updateMeal(String meal, dynamic id, int currentCalories){
      _calorieController.text = currentCalories.toString();

      showDialog(context: context,
       builder: (context) => AlertDialog(
        title: Text("Update calories for  $meal", style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: Colors.blueGrey,
        ),
        ),
        content: TextField(
          controller: _calorieController,
          cursorColor: Colors.green,
          decoration: InputDecoration(
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: Colors.blueGrey,
              )
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: Colors.green,
              )
            )
          ),

        ),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
            _calorieController.clear();
          },
           child: Text("Cancel",
           style:  TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.green,
           ),
           ),
           ),
           TextButton(onPressed: () async{
           try{
            await mealDB.updateMeal(id, int.tryParse(_calorieController.text) ?? currentCalories);
             setState(() {
               Navigator.pop(context);
             });
             _calorieController.clear();

            if(mounted){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Calories updated successfully!"),
                ),
                );
            }
           } catch(e){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Error: $e"),
              ),
              );

           }
          },
           child: Text("Save",
           style:  TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.green,
            
           ),
           ),
           ),
        ],
       ),
      );
    }

    void deleteMeal(dynamic id) async {
      try{
        await mealDB.deleteMeal(id);
         setState(() {
               Navigator.pop(context);
             });
        if(mounted){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Calories deleted successfully!"),
                ),
                );
            }
      }
      catch(e){
       if(mounted){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Error: $e"),
                ),
                );
            }
      }
    }
  
  @override
  Widget build(BuildContext context) {
    final uid = authService.getCurrentUserUid();

    return Scaffold(
      body: _selectedIndex == 0
      ? Stack(
        children: [
          Positioned.fill(child: Image.asset("image/image.png",
          fit: BoxFit.fill),
          ),
          Positioned(
            top: 90,
            left: 0,
            right: 0,
          child: Text("HEALTHQUEST",
          textAlign: TextAlign.center,style: 
          TextStyle(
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
                        child: Padding(
                          padding: const EdgeInsets.all(30.0),
                          
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Today, ${getFormattedDate()}", style: TextStyle(
                                color: const Color.fromARGB(172, 76, 175, 79),
                                fontSize: 18,
                              ),
                              ),
                              SizedBox(height: 30),
                              SizedBox(
                              height: 400,
                              width: double.infinity,
                                  child: Card(
                                   color: Colors.white,
                                   elevation: 5,
                                   shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)
                                   ),
                                     child: Padding(
                                       padding: const EdgeInsets.all(20.0),
                                       child: Column(
                                         children: [
                                           Align(
                                            alignment: Alignment.topLeft,
                                             child: Text("Meals",
                                             style: TextStyle(
                                              color: Colors.green,
                                              fontSize: 22,
                                              fontWeight: FontWeight.w600,
                                             ),
                                             ),
                                           ),
                                           SizedBox(height: 15),

                                           StreamBuilder(
                                            stream: mealDB.table.stream(primaryKey: ['id']).eq('uid', uid!), 
                                            builder: (context, snapshot){
                                              int breakfastCalories = 0;
                                              int lunchCalories = 0;
                                              int dinnerCalories = 0;

                                              dynamic breakfastId;
                                              dynamic lunchId;
                                              dynamic dinnerId;

                                              if(snapshot.hasData){
                                                final meals = snapshot.data!;
                                                final breakfastData = meals.where((m) => m['meal_type'] == 'Breakfast').toList();
                                                if(breakfastData.isNotEmpty){
                                                  breakfastCalories = breakfastData.last['calories'] ?? 0;
                                                  breakfastId = breakfastData.last['id'];
                                                }

                                                final lunchData = meals.where((m) => m['meal_type'] == 'Lunch').toList();
                                                if(lunchData.isNotEmpty){
                                                  lunchCalories = lunchData.last['calories'] ?? 0;
                                                   lunchId = lunchData.last['id'];
                                                }

                                                final dinnerData = meals.where((m) => m['meal_type'] == 'Dinner').toList();
                                                if(dinnerData.isNotEmpty){
                                                  dinnerCalories = dinnerData.last['calories'] ?? 0;
                                                   dinnerId = dinnerData.last['id'];
                                                }
                                              }
                                              return Column(
                                               children: [
                                                 Card(
                                                  color: Colors.white,
                                                  elevation: 3,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(10),
                                                  ),
                                                  child: Slidable(
                                                    endActionPane: ActionPane(
                                                      motion: StretchMotion(
                                                        
                                                      ), 
                                                      children: [
                                                        SlidableAction(
                                                          onPressed: ((context){
                                                            updateMeal("Breakfast", breakfastId, breakfastCalories);
                                                          }),
                                                          backgroundColor: Colors.green,
                                                          icon: Icons.edit,
                                                          ),
                                                          SlidableAction(
                                                          onPressed: ((context){
                                                            showDialog(
                                                              context: context, 
                                                              builder: (context) => AlertDialog(
                                                                title: Text("Delete Breakfast?", style: TextStyle(
                                                                  fontSize: 18,
                                                                  fontWeight: FontWeight.bold,
                                                                  color: Colors.blueGrey,
                                                                ),),
                                                                content: Text("Are you sure you want to delete this meal entry?", style: TextStyle(
                                                                  fontSize: 14,
                                                                  color: Colors.blueGrey,
                                                                ),),
                                                                actions: [
                                                                  TextButton(onPressed: () => Navigator.pop(context),
                                                                   child: Text("Cancel", style: TextStyle(
                                                                    fontSize: 18,
                                                                    fontWeight: FontWeight.w600,
                                                                    color: Colors.green,
                                                                   ),)),
                                                                   TextButton(
                                                                    onPressed:(){
                                                                      if (breakfastId != null){
                                                                        deleteMeal(breakfastId);
                                                                      }
                                                                    }, 
                                                                   child: Text("Delete", style: TextStyle(
                                                                    fontSize: 18,
                                                                    fontWeight: FontWeight.w600,
                                                                    color: Colors.red,
                                                                   ),))
                                                                ],
                                                                
                                                              ));
                                                          }),
                                                          backgroundColor: Colors.yellow,
                                                          icon: Icons.delete,
                                                          ),
                                                      ],
                                                    ),
                                                    child: ListTile(
                                                          title: Text("Breakfast", style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight: FontWeight.bold,
                                                            color: Colors.blueGrey,
                                                          ),),
                                                          subtitle: Text("$breakfastCalories cal",style: TextStyle(
                                                            color: Colors.blueGrey,
                                                            fontSize: 12,
                                                          ),),
                                                          
                                                          trailing: Icon(Icons.add),
                                                          onTap: () {
                                                            addCalories("Breakfast");
                                                          },
                                                        ),
                                                      ),  
                                                    
                                                    ),
                                                   SizedBox(height: 15),
                                             Card(
                                              color: Colors.white,
                                              elevation: 3,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              child: Slidable(
                                                endActionPane: ActionPane(
                                                  motion: StretchMotion(

                                                  ), 
                                                  children: [
                                                    SlidableAction(
                                                      onPressed: ((context){
                                                        updateMeal("Lunch", lunchId, lunchCalories);
                                                      }),
                                                      backgroundColor: Colors.green,
                                                      icon: Icons.edit,
                                                      ),
                                                      SlidableAction(
                                                      onPressed: ((context){
                                                         showDialog(
                                                              context: context, 
                                                              builder: (context) => AlertDialog(
                                                                title: Text("Delete Lunch?", style: TextStyle(
                                                                  fontSize: 18,
                                                                  fontWeight: FontWeight.bold,
                                                                  color: Colors.blueGrey,
                                                                ),),
                                                                content: Text("Are you sure you want to delete this meal entry?", style: TextStyle(
                                                                  fontSize: 14,
                                                                  color: Colors.blueGrey,
                                                                ),),
                                                                actions: [
                                                                  TextButton(onPressed: () => Navigator.pop(context),
                                                                   child: Text("Cancel", style: TextStyle(
                                                                    fontSize: 18,
                                                                    fontWeight: FontWeight.w600,
                                                                    color: Colors.green,
                                                                   ),)),
                                                                   TextButton(
                                                                    onPressed:(){
                                                                      if (lunchId != null){
                                                                        deleteMeal(lunchId);
                                                                      }
                                                                    }, 
                                                                   child: Text("Delete", style: TextStyle(
                                                                    fontSize: 18,
                                                                    fontWeight: FontWeight.w600,
                                                                    color: Colors.red,
                                                                   ),))
                                                                ],
                                                                
                                                              ));
                                                      }),
                                                      backgroundColor: Colors.yellow,
                                                      icon: Icons.delete,
                                                      ),
                                                  ]
                                                  ),
                                               
                                                  child: ListTile(
                                                    title: Text("Lunch", style: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight: FontWeight.bold,
                                                      color: Colors.blueGrey,
                                                    ),),
                                                    subtitle: Text("$lunchCalories cal",style: TextStyle(
                                                      color: Colors.blueGrey,
                                                      fontSize: 12,
                                                    ),),
                                                    trailing: Icon(Icons.add),
                                                    onTap: () {
                                                      addCalories("Lunch");
                                                    },
                                                  ),
                                             ),
                                             ),
                                              SizedBox(height: 15),
                                             Card(
                                              color: Colors.white,
                                              elevation: 3,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              child: Slidable(
                                                endActionPane: ActionPane(
                                                  motion: StretchMotion(), 
                                                  children: [
                                                    SlidableAction(
                                                      onPressed: ((context){
                                                        updateMeal("Dinner", dinnerId, dinnerCalories);
                                                      }),
                                                      backgroundColor: Colors.green,
                                                      icon: Icons.edit,
                                                      ),
                                                      SlidableAction(
                                                      onPressed: ((context){
                                                         showDialog(
                                                              context: context, 
                                                              builder: (context) => AlertDialog(
                                                                title: Text("Delete Dinner?", style: TextStyle(
                                                                  fontSize: 18,
                                                                  fontWeight: FontWeight.bold,
                                                                  color: Colors.blueGrey,
                                                                ),),
                                                                content: Text("Are you sure you want to delete this meal entry?", style: TextStyle(
                                                                  fontSize: 14,
                                                                  color: Colors.blueGrey,
                                                                ),),
                                                                actions: [
                                                                  TextButton(onPressed: () => Navigator.pop(context),
                                                                   child: Text("Cancel", style: TextStyle(
                                                                    fontSize: 18,
                                                                    fontWeight: FontWeight.w600,
                                                                    color: Colors.green,
                                                                   ),)),
                                                                   TextButton(
                                                                    onPressed:(){
                                                                      if (dinnerId != null){
                                                                        deleteMeal(dinnerId);
                                                                      }
                                                                    }, 
                                                                   child: Text("Delete", style: TextStyle(
                                                                    fontSize: 18,
                                                                    fontWeight: FontWeight.w600,
                                                                    color: Colors.red,
                                                                   ),))
                                                                ],
                                                                
                                                              ));
                                                      }),
                                                      backgroundColor: Colors.yellow,
                                                      icon: Icons.delete,
                                                      ),
                                                  ]
                                                  ),
                                                child: ListTile(
                                                  title: Text("Dinner", style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.blueGrey,
                                                  ),),
                                                  subtitle: Text("$dinnerCalories cal",style: TextStyle(
                                                    color: Colors.blueGrey,
                                                    fontSize: 12,
                                                  ),),
                                                  trailing: Icon(Icons.add),
                                                  onTap: () {
                                                     addCalories("Dinner");
                                                  },
                                                ),
                                              ),
                                             )
                                               ],
                                             );
                                            }
                                            )
                                         ],
                                       ),
                                     ),
                                   
                                  ),
                                ),
                            ],
                          ),
                        ),
        
                      ),
                    ),
                   
        
              ],
            ),
          ),
        ],
      )
      //navigation
      : _pages[_selectedIndex - 1],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _navigateBottomBar,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.blueGrey,
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.add_chart), label: 'Progress'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),

      ],
      ),
    );
    
  }
}