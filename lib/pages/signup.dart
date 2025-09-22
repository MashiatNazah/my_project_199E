

import 'package:healthquest/auth/auth_service.dart';
import 'package:healthquest/pages/homepage.dart';
import 'package:healthquest/pages/loginpage.dart';
import 'package:flutter/material.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPage();
}

class _SignUpPage extends State<SignUpPage> {

  final authService = AuthService();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  Future <void> _SignUp() async {
    final email = _emailController.text;
    final password = _passwordController.text;
     final confirmPassword = _confirmPasswordController.text;

     if(password != confirmPassword){
      ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text("Passwords don't match")));
      return;
     }


    try{
      await authService.signUpWithEmailpassword(email, password);
      if(mounted) {
         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Registration Successful")),);
         Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Homepage(),));
      }
      
    } catch (e) {
      if (mounted){
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")),
        );
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset("image/image.png",
          fit: BoxFit.fill),
          ),

          Center(
            child: Column(
              children: [
                Expanded(flex: 1, child: SizedBox(height: 30)),
                Expanded(
                  flex: 3,
 
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(25),
                          topRight: Radius.circular(25),
                        ),
                      ),
                      child: Column(
                        children: [
                           Padding(
                             padding: const EdgeInsets.symmetric(vertical: 18),
                             child: Text(
                                "Get Started",
                                style: TextStyle(
                                  color: Color(0xFF4CAF50),
                                  fontSize: 30,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                           ),                          
                          Padding(
                             padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                            child: TextField(
                               controller: _emailController,
                              cursorColor: Color(0xFF4CAF50),
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: Color(0xFF4CAF50)),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                labelText: "Email",
                                floatingLabelStyle: TextStyle(
                                  color: Color(0xFF4CAF50)
                                ),
                                hintText: "your@email.com",
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0xFF4CAF50),),
                                    borderRadius: BorderRadius.circular(10),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0xFF4CAF50),
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                )
                                
                              ),
                            ),
                          ),                        
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                            child: TextField(
                               controller: _passwordController,
                              cursorColor: Color(0xFF4CAF50),
                              obscureText: true,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.black),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                labelText: "Password",
                                 floatingLabelStyle: TextStyle(
                                  color: Color(0xFF4CAF50)
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0xFF4CAF50),),
                                    borderRadius: BorderRadius.circular(10),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0xFF4CAF50),
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),                          
                          Padding(
                             padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                            child: TextField(
                              controller: _confirmPasswordController,
                              cursorColor: Color(0xFF4CAF50),
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.black),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                labelText: "Confirm Password",
                                 floatingLabelStyle: TextStyle(
                                  color: Color(0xFF4CAF50)
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0xFF4CAF50),),
                                    borderRadius: BorderRadius.circular(10),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0xFF4CAF50),
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              
                              ),
                            ),
                          ),
                          SizedBox(height: 24),
                          SizedBox(height: 36,
                            child: ElevatedButton(
                              onPressed: _SignUp,
                              child: Text("Sign Up"),
                              style: ElevatedButton.styleFrom(
                                foregroundColor: Colors.white,
                                backgroundColor: Color(0xFF4CAF50),
                                minimumSize: Size(200, 50),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 20,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                                    Text("Already have an account?",
                                    style: TextStyle(
                                    fontSize: 15,
                                    color: Color(0xFF333333),
                                  ),
                                  ),
                                TextButton(
                                  onPressed: (){
                                  Navigator.push(context, 
                                  MaterialPageRoute(builder: (context) => LoginPage(),)
                                  );
                                },
                                 
                                child: Text("Sign In",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Color(0xFFFFC107),
                                ),
                                ),
                             
                                ),
                            ],
                          ),
                          
                        ],
                      ),
                    ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
    
  }
  }