import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lovecalculator/Home.dart';
import 'package:lovecalculator/UIhelper.dart';
import 'package:lovecalculator/loginpage.dart';

class forgetpass extends StatefulWidget {
  const forgetpass({super.key});

  @override
  State<forgetpass> createState() => _forgetpassState();
}

class _forgetpassState extends State<forgetpass> {
  var email=TextEditingController();
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.chevron_left), // or Icons.arrow_back_ios_new
          onPressed: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => login()));
          },
        ),
        backgroundColor: Colors.green.shade900,
      ),
      body: Stack(
        children: [
          Positioned.fill(
              child: Image(image: AssetImage("assets/images/loginbacka.jpg"),fit: BoxFit.cover,)
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              UiHelper.Customtextfield(email, "Email", false),
              SizedBox(
                child: UiHelper.CostumElevatedbutton(()async{
                  sendlink(email.text.toString());
                }, Colors.green.shade900, "Send"),
              )
            ],
          )
        ],
      ),
    );
  }

  void sendlink(String string) async{
    if(string==""){
      UiHelper.Coustomalartbox2(context, "Enter Email", (){
        Navigator.pop(context);
      });
    }else{
      try{
        await FirebaseAuth.instance.sendPasswordResetEmail(email:string).then((value) {
          UiHelper.Coustomalartbox(context, "Check Your Email", (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => login(),));
          }, (){
Navigator.pop(context);          });
        },);
      }
      on FirebaseAuthException catch (ex){
        UiHelper.Coustomalartbox2(context, ex.code.toString(), (){
          Navigator.pop(context);
        });
      }
    }
  }
}
