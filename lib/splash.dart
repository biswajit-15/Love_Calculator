import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lovecalculator/Home.dart';
import 'package:lovecalculator/loginpage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';
class splash extends StatefulWidget {
  const splash({super.key});
  @override
  State<splash> createState() => _splashState();
}
class _splashState extends State<splash> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () async{
      var log=await SharedPreferences.getInstance();
      var logto =log.getBool("loginfo");
      if(logto!=true){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => login(),));
      }else{
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Home(),));

      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade200,
      body: Center(child: Text(
        "HeartSync",
        style: GoogleFonts.pacifico(
          fontSize: 50,
          color: Colors.pink.shade900,
          shadows: [
            Shadow(
              blurRadius: 10,
              offset: Offset(2, 2),
              color: Colors.redAccent,
            )
          ],
        ),
      )),

    );
  }
}
