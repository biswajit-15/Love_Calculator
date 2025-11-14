import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lovecalculator/Home.dart';
import 'package:lovecalculator/Signin.dart';
import 'package:lovecalculator/UIhelper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'forgetpassword.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  var email=TextEditingController();
  var password=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:SingleChildScrollView(
        child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 400,
                      child: Image(image: AssetImage("assets/images/loveb.png"))
                  ),
                  UiHelper.Customtextfield(email, "Email", false),
                  UiHelper.Customtextfield(password, "Password", true),
                  SizedBox(
                    width: 200,
                    height: 40,
                    child: UiHelper.CostumElevatedbutton(()async{
                     Login(email.text.toString(),password.text.toString());
                    }, Colors.pink.shade200, "Login"),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      UiHelper.Coustomtextbutton((){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => signin(),));
                      }, "Signup", Colors.black),
                      UiHelper.Coustomtextbutton((){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => forgetpass(),));

                      }, "ForgetPassword", Colors.black)
                    ],
                  )
                ],
        ),
      )
            );


  }

  void Login(String string, String string2) async{
    if(string==""||string2==""){
      UiHelper.Coustomalartbox2(context, "Enter Required Filled ", (){
        Navigator.pop(context);
      });
    }else{
      UserCredential? userCredential;
      try{
        var ans=await SharedPreferences.getInstance();
        ans.setBool("loginfo", true);
        userCredential=await FirebaseAuth.instance.signInWithEmailAndPassword(email: string, password: string2).then(
          (value) => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Home(),)),
        );

      }
      on FirebaseException catch(ex){
        UiHelper.Coustomalartbox2(context, ex.code.toString(), (){
          Navigator.pop(context);
        });
      }
    }
  }
}