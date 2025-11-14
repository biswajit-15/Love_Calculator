import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lovecalculator/UIhelper.dart';
import 'package:lovecalculator/loginpage.dart';
class signin extends StatefulWidget {
  const signin({super.key});

  @override
  State<signin> createState() => _loginState();
}

class _loginState extends State<signin> {
  var email = TextEditingController();
  var password = TextEditingController();
  var name = TextEditingController();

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
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image(image: AssetImage("assets/images/signinkissing.png")),
            UiHelper.Customtextfield(name, "Name", false),
            UiHelper.Customtextfield(email, "Email", false),
            UiHelper.Customtextfield(password, "Password", true),
            SizedBox(
              width: 200,
              height: 40,
              child: UiHelper.CostumElevatedbutton(() async{
                signIn(email.text.toString(),password.text.toString(),name.text.toString());
              }, Colors.yellow.shade700, "Signup"),
            ),
          ],
        ),
      ),
    );
  }

  void signIn(String string, String string2,String stirng3) async{
  if(string=="" ||string2==""){
  UiHelper.Coustomalartbox2(context, "Enter Required Filled", (){
    Navigator.pop(context);
  });
  }else{
    UserCredential? userCredential;
    try{
      userCredential=await FirebaseAuth.instance.createUserWithEmailAndPassword(email: string, password:string2);
      String uid=userCredential.user!.uid;
      await FirebaseFirestore.instance.collection("user").doc(uid).set({
        "Name":stirng3.toUpperCase(),
        "Email":string,
        "Time":Timestamp.now(),
      }).then((value) => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => login(),)),);
    }
    on FirebaseAuthException catch(ex){
      UiHelper.Coustomalartbox2(context, ex.code.toString(), (){
        Navigator.pop(context);
      });
    }
  }
  }


}