
import 'package:healthquest/auth/auth_service.dart';
import 'package:healthquest/pages/homepage.dart';
import 'package:healthquest/pages/signup.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final authService = AuthService();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void login() async {
    final email = _emailController.text;
    final password = _passwordController.text;

    try{
      await authService.signInWithEmailpassword(email, password);
      if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Homepage()),
      );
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
                              "Welcome",
                              style: TextStyle(
                                color:  Color(0xFF4CAF50),
                                fontSize: 30,
                                fontWeight: FontWeight.w600
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                            child: TextField(
                              controller:_emailController,
                              cursorColor:  Color(0xFF4CAF50),
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: Color(0xFFFFC107)),
                                  borderRadius: BorderRadius.circular(10),                            
                                ),
                                labelText: "Email",
                                floatingLabelStyle: TextStyle(
                                   color:  Color(0xFF4CAF50)
                                ),
                                hintText: "your@email.com",
                                 enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:  Color(0xFF4CAF50),),
                                    borderRadius: BorderRadius.circular(10),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:  Color(0xFF4CAF50),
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
                              cursorColor:  Color(0xFF4CAF50),
                              obscureText: true,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color:  Color(0xFF4CAF50)),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                labelText: "Password",
                                floatingLabelStyle: TextStyle(
                                  color:  Color(0xFF4CAF50)
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0xFF4CAF50),),
                                    borderRadius: BorderRadius.circular(10),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:  Color(0xFF4CAF50),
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
                              onPressed: login,
                              child: const Text("Login"),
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
                                    Text("Don't have an account?",
                                    style: TextStyle(
                                    fontSize: 15,
                                    color:Color(0xFF333333),
                                  ),
                                  ),
                                  SizedBox(width: 5),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => SignUpPage()),
                                    );
                                  },
                              
                                child: Text("Sign Up",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Color(0xFFFFC107),
                                ),
                                ),
                              
                                ),
                            ],
                          )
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