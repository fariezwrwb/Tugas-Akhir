import 'package:flutter/material.dart';
import 'package:flutter_application_1/splashscreen.dart';
import 'homepage.dart';
import 'menu.dart';
import 'profile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Akhir',
      initialRoute: 'splash',
routes: {
  'splash': (context) => const SplashScreen(),
  'homepage': (context) => homepage(),
  '/menu': (context) => Menu(),
  '/profile': (context) => Profile(),
},

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
      ),
      home: SplashScreen(),
    );
  }
}
