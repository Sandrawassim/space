import 'package:flutter/material.dart';
import 'package:space/core/widgets/custom_buttons.dart';
import 'package:space/screens/home/home.dart' show Home;

import '../../core/colors.dart';


class Login extends StatelessWidget{
  static const String route="login";
  const Login ({super.key});

  @override
  Widget build(BuildContext context) {
   return Container(
     decoration: BoxDecoration(
       image: DecorationImage(image:AssetImage("assets/images/Login.png",),fit: .cover ),
     ),
     child: Scaffold(
       backgroundColor: Colors.transparent,
       body: SafeArea(
         child: Padding(
           padding: .symmetric(horizontal: 18),
           child: Column(
             children: [
               Spacer(),
               CustomButton(label: "Explore",
                   onpress: (){Navigator.pushNamedAndRemoveUntil(context,
                 Home.route,
                     (route) => false,);},
                 showIcon:true ,

           ),
             ],
         ),
       )

     ),

   ));
}}