import 'package:flutter/material.dart';
import 'package:space/screens/home/home.dart';
import 'package:space/screens/login/login.dart';
import 'package:space/screens/planet_details.dart';

void main() {
  runApp(const Space());
}

class Space extends StatelessWidget{
  const Space({super.key});

@override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Login.route,
      routes: {
        Login.route : (context)=>Login(),
        Home.route:(context)=>Home(),
        PlanetDetails.route:(_)=>PlanetDetails()
      },
    );
  }

}


