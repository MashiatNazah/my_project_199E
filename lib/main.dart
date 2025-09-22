
import 'package:healthquest/pages/profile_page.dart';
import 'package:healthquest/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


void main() async {
  await Supabase.initialize(
    anonKey:"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inp0cWxwb2h1b3pub3VoZWFmbHpwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTcxODY4MTQsImV4cCI6MjA3Mjc2MjgxNH0.5ggdoBNcvdIg8HLJpAFHBU_G6JpSRa-Yf7Kx0PgTDes",
    url: "https://ztqlpohuoznouheaflzp.supabase.co",
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Section E", home: SplashScreen(),
      theme: ThemeData(primarySwatch: Colors.green), 
      );
  }
}